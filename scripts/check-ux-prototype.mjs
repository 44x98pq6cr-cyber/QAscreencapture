#!/usr/bin/env node
// Executable assertions for the browser prototype's actual in-memory model.
// These checks are NOT iOS/App/storage/PDF/accessibility tests.
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import vm from 'node:vm';
import '../docs/ux/prototype-model.mjs';
const {makeState,transition,dirty,count}=globalThis.QAClipbookUX;
let passed=0;
const test=(name,fn)=>{fn();passed++;console.log(`PASS ${String(passed).padStart(2,'0')} ${name}`);};
const step=(s,type,rest={})=>transition(s,{type,...rest});
const session=(s,name='Session A',extra={})=>step(s,'startSession',{project:'Sample app',title:name,...extra});
const request=(s,id='capture-a',note='结账按钮没有响应')=>step(step(step(s,'beginCapture',{id}),'captureNote',{value:note}),'receiveCapture');
const saved=(s,id='capture-a')=>step(request(s,id),'saveCapture');

test('首次创建、必填项目与 setup；一活动会话需要明确切换',()=>{
 let s=makeState();assert.equal(step(s,'startSession',{project:'  '}).sessions.length,0);
 s=session(s,'Session A',{onboarding:true});assert.equal(s.screen,'setup');assert.equal(s.projects.length,1);
 const a=s.activeSessionId;assert.equal(session(s,'Session B').sessions.length,1);
 s=session(s,'Session B',{confirmReplace:true});assert.equal(s.sessions.length,2);assert.equal(s.sessions.find(i=>i.id===a).status,'paused');
});
test('模型转换保持输入不可变',()=>{
 const s=session(makeState());const before=structuredClone(s);saved(s);assert.deepEqual(s,before);
});
test('系统截图时不冻结路由；首接收前切换使用新活动目标',()=>{
 let s=session(makeState());const a=s.activeSessionId;s=session(s,'Session B',{confirmReplace:true});const b=s.activeSessionId;
 s=step(s,'beginCapture');assert.equal(s.capture.received,false);assert.equal(s.capture.targetSessionId,null);
 s=step(s,'resume',{id:a,confirmReplace:true});s=step(s,'receiveCapture');assert.equal(s.capture.targetSessionId,a);assert.notEqual(a,b);
});
test('首接收后切换/低空间重试保持 UUID 和冻结会话',()=>{
 let s=session(makeState());const a=s.activeSessionId;s=session(s,'Session B',{confirmReplace:true});const b=s.activeSessionId;
 s=request(s,'fixed-request');s=step(s,'resume',{id:a,confirmReplace:true});s=step(s,'receiveCapture');assert.equal(s.capture.targetSessionId,b);
 s=step(s,'storage',{enough:false});const before=s.issues.length;s=step(s,'saveCapture');assert.equal(s.issues.length,before);assert.equal(s.capture.saved,false);assert.equal(s.capture.id,'fixed-request');
 s=step(s,'storage',{enough:true});s=step(s,'saveCapture');assert.equal(s.issues[0].sessionId,b);assert.equal(s.issues[0].captureId,'fixed-request');
});
test('无活动/暂停后捕获进入 Quick Capture；之后可归入已结束会话',()=>{
 let s=saved(makeState());assert.equal(s.issues[0].sessionId,null);assert.equal(count(s,null),1);
 s=step(s,'endCapture');s=session(s);const a=s.activeSessionId;s=step(s,'pause',{id:a});s=saved(s,'second');assert.equal(count(s,null),2);
 s=step(s,'finish',{id:a,confirmed:true});s=step(s,'assignQuick',{id:s.issues[0].id,sessionId:a});assert.equal(count(s,a),1);assert.equal(s.sessions[0].status,'finished');
});
test('取消听写且保存动作可达：仅存图、空原话、严重度 Unset',()=>{
 let s=step(makeState(),'beginCapture');s=step(s,'captureNote',{value:'partial'});s=step(s,'dictationCanceled',{reachedSave:true});s=step(s,'receiveCapture');s=step(s,'saveCapture');
 assert.equal(s.issues.length,1);assert.equal(s.issues[0].originalTranscript,'');assert.equal(s.issues[0].title,'Needs description');assert.equal(s.issues[0].severity,'Unset');
});
test('系统取消导致保存未执行：不得成功；恢复需重新取得截图且不保证真实保图',()=>{
 let s=step(makeState(),'beginCapture');const old=s.capture.id;s=step(s,'dictationCanceled',{reachedSave:false});assert.equal(s.capture.stage,'interrupted');
 s=step(s,'receiveCapture');assert.equal(s.capture.received,false);s=step(s,'saveCapture');assert.equal(s.issues.length,0);assert.equal(s.capture.saved,false);
 s=step(s,'recoverImport');assert.notEqual(s.capture.id,old);assert.equal(s.capture.received,false);s=step(s,'receiveCapture');s=step(s,'saveCapture');assert.equal(s.issues.length,1);
});
test('接收前不能成功；收到后输入不能改写冻结的原话',()=>{
 let s=step(makeState(),'beginCapture');s=step(s,'saveCapture');assert.equal(s.issues.length,0);
 s=step(s,'captureNote',{value:'原话'});s=step(s,'receiveCapture');s=step(s,'captureNote',{value:'被修改'});s=step(s,'saveCapture');assert.equal(s.issues[0].originalTranscript,'原话');
});
test('相同捕获 UUID 重投只产生一次问题和一次会话修订',()=>{
 let s=saved(session(makeState()),'same-id');const rev=s.sessions[0].revision;s=step(s,'saveCapture');assert.equal(s.issues.length,1);assert.equal(s.sessions[0].revision,rev);
 s=step(s,'endCapture');s=saved(s,'same-id');assert.equal(s.issues.length,1);assert.equal(s.capture.saved,true);
});
test('低空间无假成功；离开未保存捕获有守卫，继续保留输入',()=>{
 let s=request(makeState());s=step(s,'storage',{enough:false});s=step(s,'saveCapture');assert.equal(s.capture.saved,false);assert.equal(s.screen,'capture');assert.equal(s.issues.length,0);
 s=step(s,'navigate',{screen:'projects'});assert.equal(s.pending.kind,'leaveCapture');s=step(s,'resolve',{choice:'stay'});assert.ok(s.capture);
 s=step(s,'navigate',{screen:'projects'});s=step(s,'resolve',{choice:'discard'});assert.equal(s.capture,null);assert.equal(s.screen,'projects');
});
test('问题返回守卫：继续保草稿，放弃恢复已存数据和原始内容',()=>{
 let s=saved(session(makeState()));s=step(s,'endCapture');const i=s.issues[0];s=step(s,'openIssue',{id:i.id});s=step(s,'edit',{field:'description',value:'尚未保存'});assert.ok(dirty(s));
 s=step(s,'navigate',{screen:'projects'});assert.equal(s.screen,'issue');s=step(s,'resolve',{choice:'stay'});assert.equal(s.editing.value.description,'尚未保存');
 s=step(s,'navigate',{screen:'projects'});s=step(s,'resolve',{choice:'discard'});assert.equal(s.issues[0].description,i.description);assert.equal(s.issues[0].originalTranscript,i.originalTranscript);assert.equal(s.screen,'projects');
});
test('保存编辑、非破坏标注和撤回；同值 Save 不产生假新修订',()=>{
 let s=saved(session(makeState()));const original=structuredClone(s.issues[0]);s=step(s,'openIssue',{id:original.id});s=step(s,'annotate');s=step(s,'undoAnnotation');assert.equal(s.editing.value.annotations.length,0);
 s=step(s,'annotate');s=step(s,'edit',{field:'description',value:'Edited observation'});s=step(s,'saveIssue');assert.ok(!dirty(s));assert.equal(s.issues[0].description,'Edited observation');assert.equal(s.issues[0].annotations.length,1);
 assert.equal(s.issues[0].originalImage,original.originalImage);assert.equal(s.issues[0].originalTranscript,original.originalTranscript);
 const rev=s.sessions[0].revision;s=step(s,'saveIssue');assert.equal(s.sessions[0].revision,rev);
});
test('finish 要确认；结束后仍可打开问题、保存与导出',()=>{
 let s=saved(session(makeState()));s=step(s,'endCapture');const id=s.reviewSessionId;s=step(s,'finish',{id});assert.equal(s.sessions[0].status,'active');assert.equal(s.pending.kind,'finish');
 s=step(s,'resolve',{choice:'stay'});assert.equal(s.sessions[0].status,'active');s=step(s,'finish',{id});s=step(s,'resolve',{choice:'discard'});assert.equal(s.sessions[0].status,'finished');assert.equal(s.activeSessionId,null);
 s=step(s,'openIssue',{id:s.issues[0].id});s=step(s,'edit',{field:'expected',value:'Navigate to receipt'});s=step(s,'saveIssue');s=step(s,'export');assert.equal(s.screen,'export');
});
test('空会话/未存修改不得导出；生成失败不创建版本',()=>{
 let s=session(makeState());s=step(s,'export');assert.notEqual(s.screen,'export');s=saved(s);s=step(s,'endCapture');s=step(s,'openIssue',{id:s.issues[0].id});s=step(s,'edit',{field:'title',value:'New title'});s=step(s,'export');assert.equal(s.screen,'issue');
 s=step(s,'saveIssue');s=step(s,'export');s=step(s,'generate',{fail:true});assert.equal(s.reports.length,0);assert.equal(s.screen,'export');
});
test('报告配置保留、分享取消保版本；编辑后旧报告快照不变，新版递增',()=>{
 let s=saved(session(makeState()));s=step(s,'endCapture');s=step(s,'export');s=step(s,'exportConfig',{field:'paper',value:'US Letter'});s=step(s,'exportConfig',{field:'language',value:'中文'});s=step(s,'exportConfig',{field:'cover',value:false});s=step(s,'generate');
 const first=structuredClone(s.reports[0]);assert.equal(first.config.paper,'US Letter');assert.equal(first.config.cover,false);s=step(s,'share');s=step(s,'shareCancel');assert.equal(s.reports.length,1);assert.equal(s.previewId,first.id);
 s=step(s,'openIssue',{id:s.issues[0].id});s=step(s,'edit',{field:'description',value:'新内容'});s=step(s,'saveIssue');assert.notEqual(s.sessions[0].revision,first.revision);assert.deepEqual(s.reports[0],first);
 s=step(s,'export');s=step(s,'generate');assert.equal(s.reports[1].version,2);assert.equal(s.reports[1].issueSnapshot[0].description,'新内容');s=step(s,'viewReport',{id:first.id});assert.equal(s.previewId,first.id);
});
test('同 UUID 异原话/异图为冲突，保留双方，不得假成功',()=>{
 let s=saved(session(makeState()),'same-id');const original=structuredClone(s.issues[0]);s=step(s,'endCapture');
 s=request(s,'same-id','不同的原始转写');s=step(s,'saveCapture');assert.equal(s.capture.saved,false);assert.equal(s.capture.stage,'conflict');assert.deepEqual(s.issues[0],original);assert.equal(s.capture.transcript,'不同的原始转写');
 s=step(s,'recoverImport');assert.notEqual(s.capture.id,'same-id');s=step(s,'receiveCapture');s=step(s,'saveCapture');assert.equal(s.issues.length,2);assert.deepEqual(s.issues[0],original);
 s=step(s,'endCapture');s=request(s,'same-id',original.originalTranscript);s.capture.screenshot='different-image';s=step(s,'saveCapture');assert.equal(s.capture.saved,false);assert.equal(s.issues.length,2);
});
test('重复 UUID 原目标是 Quick Capture，新 Active 不把旧问题改投',()=>{
 let s=saved(makeState(),'quick-id');s=step(s,'endCapture');s=session(s);s=request(s,'quick-id');assert.equal(s.capture.targetSessionId,null);s=step(s,'saveCapture');assert.equal(count(s,null),1);assert.equal(s.issues.length,1);
});
test('已成功的捕获切 tab 不触发未保存警告；结果保留',()=>{
 let s=saved(makeState());s=step(s,'navigate',{screen:'settings'});assert.equal(s.pending,null);assert.equal(s.capture,null);assert.equal(s.issues.length,1);assert.equal(s.screen,'settings');
});
test('保存并离开：成功才导航，失败保留原页、文字、标注',()=>{
 let s=saved(session(makeState()));s=step(s,'endCapture');const id=s.issues[0].id;s=step(s,'openIssue',{id});s=step(s,'edit',{field:'description',value:'未保存文字'});s=step(s,'annotate');s=step(s,'editSaveFailure',{fail:true});
 s=step(s,'navigate',{screen:'projects'});s=step(s,'resolve',{choice:'save'});assert.equal(s.screen,'issue');assert.ok(dirty(s));assert.equal(s.editing.value.description,'未保存文字');assert.equal(s.editing.value.annotations.length,1);assert.equal(s.pending,null);assert.notEqual(s.issues[0].description,'未保存文字');
 s=step(s,'editSaveFailure',{fail:false});s=step(s,'navigate',{screen:'projects'});s=step(s,'resolve',{choice:'save'});assert.equal(s.screen,'projects');assert.equal(s.issues[0].description,'未保存文字');assert.equal(s.issues[0].annotations.length,1);
});
test('重新激活 Finished 和切换另一个 Active：必须确认，取消不改变目标',()=>{
 let s=session(makeState());const a=s.activeSessionId;s=step(s,'finish',{id:a,confirmed:true});s=session(s,'Session B');const b=s.activeSessionId;
 s=step(s,'resume',{id:a});assert.equal(s.pending.kind,'switchActive');assert.equal(s.activeSessionId,b);s=step(s,'resolve',{choice:'stay'});assert.equal(s.activeSessionId,b);
 s=step(s,'resume',{id:a});s=step(s,'resolve',{choice:'discard'});assert.equal(s.activeSessionId,a);assert.equal(s.sessions.find(x=>x.id===b).status,'paused');
});
test('首次导出继承会话语言；用户设置按会话保留而不重置',()=>{
 let s=saved(session(makeState(),'中文会话',{language:'中文'}));s=step(s,'endCapture');const a=s.reviewSessionId;s=step(s,'export');assert.equal(s.exportConfig.language,'中文');s=step(s,'exportConfig',{field:'language',value:'English'});
 s=session(s,'原文会话',{confirmReplace:true});s=saved(s,'second-session');s=step(s,'endCapture');s=step(s,'export');assert.equal(s.exportConfig.language,'Original');
 s=step(s,'openSession',{id:a});s=step(s,'export');assert.equal(s.exportConfig.language,'English');
});
test('旧报告分享三选：取消保留、明确分享旧版或重新生成',()=>{
 let s=saved(session(makeState()));s=step(s,'endCapture');s=step(s,'export');s=step(s,'generate');const old=s.previewId;s=step(s,'openIssue',{id:s.issues[0].id});s=step(s,'edit',{field:'title',value:'Updated'});s=step(s,'saveIssue');s=step(s,'viewReport',{id:old});
 s=step(s,'share');assert.equal(s.pending.kind,'staleShare');assert.equal(s.screen,'preview');s=step(s,'resolve',{choice:'stay'});assert.equal(s.reports.length,1);
 s=step(s,'share');s=step(s,'resolve',{choice:'shareOld'});assert.equal(s.screen,'share');s=step(s,'shareCancel');assert.equal(s.previewId,old);
 s=step(s,'share');s=step(s,'resolve',{choice:'regenerate'});assert.equal(s.screen,'export');assert.equal(s.reports.length,1);
});
test('删除问题：先确认范围，取消不变；确认清相关历史报告、保留兄弟问题、防重放复活',()=>{
 let s=saved(session(makeState()),'keep-id');s=step(s,'endCapture');s=step(s,'export');s=step(s,'generate');const keepReport=s.reports[0].id;const sibling=s.issues[0].id;
 s=saved(s,'delete-id');s=step(s,'endCapture');s=step(s,'export');s=step(s,'generate');s=step(s,'export');s=step(s,'generate');const victim=s.issues[1];s=step(s,'openIssue',{id:victim.id});
 s=step(s,'deleteIssue',{id:victim.id});assert.equal(s.pending.reportCount,2);s=step(s,'resolve',{choice:'stay'});assert.equal(s.issues.length,2);assert.equal(s.reports.length,3);
 s=step(s,'deleteIssue',{id:victim.id});s=step(s,'resolve',{choice:'discard'});assert.equal(s.issues.length,1);assert.equal(s.issues[0].id,sibling);assert.deepEqual(s.reports.map(r=>r.id),[keepReport]);assert.ok(s.deletedCaptureIds.includes('delete-id'));
 s=step(s,'export');s=step(s,'generate');assert.equal(s.reports.at(-1).version,4);
 s=request(s,'delete-id');s=step(s,'saveCapture');assert.equal(s.issues.length,1);assert.equal(s.capture.saved,false);assert.equal(s.capture.stage,'conflict');
});
test('从未保存编辑进入删除也先保护草稿，再显示不可恢复确认',()=>{
 let s=saved(session(makeState()));s=step(s,'endCapture');const id=s.issues[0].id;s=step(s,'openIssue',{id});s=step(s,'edit',{field:'description',value:'Draft'});s=step(s,'deleteIssue',{id});assert.equal(s.pending.kind,'deleteIssueDraft');
 s=step(s,'resolve',{choice:'stay'});assert.equal(s.editing.value.description,'Draft');s=step(s,'deleteIssue',{id});s=step(s,'resolve',{choice:'save'});assert.equal(s.pending.kind,'deleteIssue');assert.equal(s.issues[0].description,'Draft');
});

test('捕获退出保存守卫：成功才离开，低空间/系统中断不假成功',()=>{
 let s=step(makeState(),'beginCapture');s=step(s,'captureNote',{value:'保留这段输入'});s=step(s,'storage',{enough:false});s=step(s,'navigate',{screen:'projects'});s=step(s,'resolve',{choice:'save'});assert.equal(s.screen,'capture');assert.equal(s.issues.length,0);assert.equal(s.capture.transcript,'保留这段输入');
 s=step(s,'storage',{enough:true});s=step(s,'navigate',{screen:'projects'});s=step(s,'resolve',{choice:'save'});assert.equal(s.screen,'projects');assert.equal(s.capture,null);assert.equal(s.issues[0].originalTranscript,'保留这段输入');
 s=step(s,'beginCapture');s=step(s,'dictationCanceled',{reachedSave:false});s=step(s,'navigate',{screen:'projects'});s=step(s,'resolve',{choice:'save'});assert.equal(s.screen,'capture');assert.equal(s.issues.length,1);assert.equal(s.capture.saved,false);
});

test('HTML 使用真实同源模型、脚本语法有效、无外部 URL / 持久化 API',()=>{
 const html=readFileSync(new URL('../docs/ux/prototype.html',import.meta.url),'utf8');assert.match(html,/<script src="prototype-model\.mjs"><\/script>/);
 for(const match of html.matchAll(/<script>([\s\S]*?)<\/script>/g))new vm.Script(match[1]);
 assert.doesNotMatch(html,/\b(?:fetch|XMLHttpRequest|localStorage|sessionStorage|indexedDB)\s*[.(]/);
 assert.doesNotMatch(html,/(?:src|href)=["']https?:/);assert.match(html,/NOT RUN/);assert.match(html,/刷新即清空/);
});
console.log(`\n${passed} passed, 0 failed. Scope: in-memory UX model + inline JavaScript syntax only. Browser/iOS/Shortcuts/durable storage/PDF/accessibility runtime: NOT RUN by this script.`);
