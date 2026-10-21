/* Pure in-memory UX model. No storage, network, iOS or filesystem calls.
   Classic-script compatible so prototype.html can be opened directly as file://.
   Node checks import this file for the same model, via globalThis.QAClipbookUX. */
(() => {
  const clone = value => structuredClone(value);
  const makeState = () => ({screen:'welcome', tab:'projects', projects:[], sessions:[], activeSessionId:null, issues:[], deletedCaptureIds:[], capture:null, editing:null, pending:null, reviewSessionId:null, reports:[], previewId:null, exportSessionId:null, exportConfigs:{}, exportConfig:{cover:true, summary:true, metadata:true, paper:'A4', density:'large', language:'Original'}, notice:'', nextId:1});
  const dirty = state => !!state.editing && JSON.stringify(state.editing.value)!==JSON.stringify(state.editing.base);
  const count = (state,id) => state.issues.filter(i=>i.sessionId===id).length;
  const editable = issue => ({title:issue.title,description:issue.description,severity:issue.severity,status:issue.status,actual:issue.actual,expected:issue.expected,steps:issue.steps,annotations:clone(issue.annotations)});
  function navigate(s, screen) {
    if (dirty(s)) {s.pending={kind:'navigate',screen};return;}
    if (s.capture && !s.capture.saved && !['capture','captureResult'].includes(screen)) {s.pending={kind:'leaveCapture',screen};return;}
    if(s.capture?.saved&&!['capture','captureResult'].includes(screen))s.capture=null;
    s.screen=screen; s.editing=null; s.notice='';
    if (['projects','sessions','settings'].includes(screen)) s.tab=screen;
  }
  function transition(state,event) {
    const s=clone(state);s.notice='';
    const issue=()=>s.issues.find(i=>i.id===s.editing?.id);
    switch(event.type) {
      case 'navigate':navigate(s,event.screen);break;
      case 'onboard':s.screen='newSession';break;
      case 'startSession': {
        if (!event.project?.trim()) {s.notice='请输入项目名称。';break;}
        if (s.activeSessionId && !event.confirmReplace) {s.notice='已有活动会话；请明确确认切换。';break;}
        if (s.activeSessionId) s.sessions.find(i=>i.id===s.activeSessionId).status='paused';
        let p=s.projects.find(i=>i.name===event.project.trim());
        if (!p) {p={id:`p${s.nextId++}`,name:event.project.trim()};s.projects.push(p);}
        const session={id:`s${s.nextId++}`,projectId:p.id,title:event.title?.trim()||'测试会话',build:event.build?.trim()||'',tester:event.tester?.trim()||'',language:event.language||'Original',status:'active',revision:0};
        s.sessions.push(session);s.activeSessionId=session.id;s.reviewSessionId=session.id;s.screen=event.onboarding?'setup':'session';s.tab='sessions';break;
      }
      case 'setupReady':s.screen='projects';s.tab='projects';s.notice='仅完成演示中的阅读确认；真实快捷指令设置与测试 NOT RUN。';break;
      case 'openSession':s.reviewSessionId=event.id;s.screen='session';s.tab='sessions';break;
      case 'pause': {
        const session=s.sessions.find(i=>i.id===event.id);if(session?.status==='active'){session.status='paused';s.activeSessionId=null;}break;
      }
      case 'resume': {
        const session=s.sessions.find(i=>i.id===event.id);if(!session)break;
        if(s.activeSessionId&&s.activeSessionId!==event.id&&!event.confirmReplace){s.pending={kind:'switchActive',id:event.id};break;}
        if(s.activeSessionId)s.sessions.find(i=>i.id===s.activeSessionId).status='paused';session.status='active';s.activeSessionId=session.id;break;
      }
      case 'finish': {
        if(!event.confirmed){s.pending={kind:'finish',id:event.id};break;}
        const session=s.sessions.find(i=>i.id===event.id);if(session){session.status='finished';if(s.activeSessionId===event.id)s.activeSessionId=null;s.screen='session';s.notice='样例会话已结束；问题仍可编辑并重新导出。';}s.pending=null;break;
      }
      case 'beginCapture': {
        if(dirty(s)){s.notice='请先保存或放弃问题编辑。';break;}
        s.capture={id:event.id||`c${s.nextId++}`,targetSessionId:null,received:false,screenshot:'illustrative-checkout-v1',transcript:'',stage:'screenshot',reachedSave:true,enoughSpace:true,saved:false};s.screen='capture';break;
      }
      case 'captureNote':if(s.capture&&!s.capture.saved&&!s.capture.received){s.capture.transcript=event.value;s.capture.stage='note';}break;
      case 'dictationCanceled':if(s.capture&&!s.capture.saved&&!s.capture.received){s.capture.transcript='';s.capture.reachedSave=event.reachedSave;s.capture.stage=event.reachedSave?'note':'interrupted';s.notice=event.reachedSave?'听写取消；若保存动作可执行，可保存截图并标记 Needs description。':'系统中断且保存动作未执行：尚未保存。请从系统截图保留位置通过 Share / Import 重新导入；此原型不证明截图仍在设备中。';}break;
      case 'receiveCapture': {
        const c=s.capture;if(!c||c.received)break;
        if(!c.reachedSave){s.notice='系统已中断，QAClipbook 没有收到保存请求。';break;}
        const existing=s.issues.find(i=>i.captureId===c.id);c.received=true;c.targetSessionId=existing?existing.sessionId:s.activeSessionId;c.stage='received';s.notice='首接收时已冻结样例路由；后续切换会话不改动本次请求。';break;
      }
      case 'storage':if(s.capture)s.capture.enoughSpace=event.enough;break;
      case 'saveCapture': {
        const c=s.capture;if(!c)break;
        if(!c.reachedSave){s.notice='未到达保存动作；不能显示保存成功。请走 Share / Import 恢复路径。';break;}
        if(!c.received){s.notice='QAClipbook 尚未收到保存请求；不能显示保存成功。';break;}
        if(s.deletedCaptureIds.includes(c.id)){s.notice='该捕获 ID 对应的问题已删除；重投不会恢复它。当前输入仍留在内存，需要核对后作为新捕获导入。';c.stage='conflict';break;}
        const old=s.issues.find(i=>i.captureId===c.id);
        if(old){
          if(old.originalImage!==c.screenshot||old.originalTranscript!==c.transcript){c.saved=false;c.stage='conflict';s.notice='捕获 ID 冲突：内容不同，未覆盖原问题，也未显示成功。旧样例和当前输入均保留在内存，请核对后作为新捕获导入。';break;}
          c.saved=true;s.screen='captureResult';s.notice='同一 UUID 与相同原图/原话：复用原目标的问题，数量未增加。';break;
        }
        if(!c.enoughSpace){s.notice='空间不足：未保存。保留当前样例输入，清理空间后重试；实际 iOS 恢复 NOT RUN。';break;}
        const target=s.sessions.find(i=>i.id===c.targetSessionId);
        const i={id:`i${s.nextId++}`,captureId:c.id,sessionId:c.targetSessionId,originalImage:c.screenshot,originalTranscript:c.transcript,title:c.transcript?c.transcript.slice(0,72):'Needs description',description:c.transcript,severity:'Unset',status:'Open',actual:'',expected:'',steps:'',annotations:[],revision:1};
        s.issues.push(i);if(target)target.revision++;c.saved=true;s.screen='captureResult';s.notice='已加入内存样例；刷新即丢失，不代表已在设备持久保存。';break;
      }
      case 'endCapture':s.reviewSessionId=s.capture?.targetSessionId;s.capture=null;s.screen=s.reviewSessionId?'session':'quick';break;
      case 'recoverImport': {
        if(!s.capture)break;s.capture.reachedSave=true;s.capture.stage='note';s.capture.id=`c${s.nextId++}`;s.capture.saved=false;s.capture.received=false;s.capture.targetSessionId=null;s.screen='capture';s.notice='模拟重新取得截图；实际 Share / Import 和原图可用性 NOT RUN。';break;
      }
      case 'openIssue': {
        if(dirty(s)){s.pending={kind:'openIssue',id:event.id};break;}
        const i=s.issues.find(i=>i.id===event.id);if(!i)break;s.editing={id:i.id,value:editable(i),base:editable(i),saveFails:false};s.screen='issue';break;
      }
      case 'edit':if(s.editing&&Object.hasOwn(s.editing.value,event.field))s.editing.value[event.field]=event.value;break;
      case 'annotate':if(s.editing)s.editing.value.annotations.push({kind:'circle',x:0.7,y:0.8});break;
      case 'undoAnnotation':if(s.editing)s.editing.value.annotations.pop();break;
      case 'resetAnnotations':if(s.editing)s.editing.value.annotations=[];break;
      case 'editSaveFailure':if(s.editing)s.editing.saveFails=event.fail;break;
      case 'saveIssue': {
        const i=issue();if(!i)break;if(!dirty(s)){s.notice='没有未保存修改。';break;}if(s.editing.saveFails){s.notice='模拟保存失败：空间不足。留在原页并保留未保存文字与标注，清理空间后重试。';break;}Object.assign(i,clone(s.editing.value));i.revision++;const se=s.sessions.find(x=>x.id===i.sessionId);if(se)se.revision++;s.editing.base=editable(i);s.notice='样例修改已保存到本页内存；原图与原始转写未修改。';break;
      }
      case 'deleteIssue': {
        const i=s.issues.find(i=>i.id===event.id);if(!i)break;
        if(dirty(s)){s.pending={kind:'deleteIssueDraft',id:event.id};break;}
        s.pending={kind:'deleteIssue',id:i.id,reportCount:s.reports.filter(r=>r.issueSnapshot.some(x=>x.id===i.id)).length};break;
      }
      case 'deleteIssueConfirmed': {
        const i=s.issues.find(i=>i.id===event.id);if(!i)break;
        s.deletedCaptureIds.push(i.captureId);s.reports=s.reports.filter(r=>!r.issueSnapshot.some(x=>x.id===i.id));s.issues=s.issues.filter(x=>x.id!==i.id);
        const session=s.sessions.find(x=>x.id===i.sessionId);if(session)session.revision++;
        s.pending=null;s.editing=null;s.previewId=null;s.reviewSessionId=i.sessionId;s.screen=i.sessionId?'session':'quick';
        s.notice='样例问题、原件引用、编辑和包含它的本地报告快照已移除。其他问题保留；外部副本无法撤回。此原型没有删除真实文件。';break;
      }
      case 'assignQuick': {
        const i=s.issues.find(x=>x.id===event.id),se=s.sessions.find(x=>x.id===event.sessionId);
        if(i&&i.sessionId===null&&se){i.sessionId=se.id;i.revision++;se.revision++;s.notice='样例已归入所选会话；原始内容保留。';}break;
      }
      case 'export': {
        if(dirty(s)){s.notice='先保存或放弃编辑，避免导出未保存内容。';break;}
        if(!count(s,s.reviewSessionId)){s.notice='会话还没有问题；先添加截图，再生成报告。';break;}
        if(s.exportSessionId!==s.reviewSessionId){s.exportConfig=clone(s.exportConfigs[s.reviewSessionId]||{cover:true,summary:true,metadata:true,paper:'A4',density:'large',language:s.sessions.find(i=>i.id===s.reviewSessionId)?.language||'Original'});s.exportSessionId=s.reviewSessionId;}
        s.screen='export';break;
      }
      case 'exportConfig':if(Object.hasOwn(s.exportConfig,event.field)){s.exportConfig[event.field]=event.value;s.exportConfigs[s.reviewSessionId]=clone(s.exportConfig);}break;
      case 'generate': {
        if(event.fail){s.notice='模拟生成失败：没有创建新版本。请释放空间后重试；历史版本仍保留。';break;}
        const session=s.sessions.find(i=>i.id===s.reviewSessionId);if(!session||!count(s,session.id)){s.notice='没有可导出的问题。';break;}
        session.reportSequence=(session.reportSequence||0)+1;
        const report={id:`r${s.nextId++}`,sessionId:session.id,revision:session.revision,version:session.reportSequence,config:clone(s.exportConfig),issueSnapshot:clone(s.issues.filter(i=>i.sessionId===session.id))};
        s.reports.push(report);s.previewId=report.id;s.screen='preview';s.notice='报告内容快照演示；没有生成真实 PDF 文件。';break;
      }
      case 'viewReport':{const r=s.reports.find(r=>r.id===event.id);if(r){s.previewId=event.id;s.reviewSessionId=r.sessionId;s.screen='preview';}break;}
      case 'share': {const r=s.reports.find(r=>r.id===s.previewId);if(!r)break;if(r.revision!==s.sessions.find(i=>i.id===r.sessionId)?.revision){s.pending={kind:'staleShare'};break;}s.screen='share';break;}
      case 'shareOld':s.pending=null;s.screen='share';break;
      case 'shareCancel':s.screen='preview';s.notice='已取消模拟分享；此样例报告版本仍保留于内存，没有发送任何数据。';break;
      case 'resolve': {
        const p=s.pending;if(!p)break;
        if(event.choice==='stay'){s.pending=null;break;}
        if(event.choice==='save'&&['navigate','openIssue','deleteIssueDraft'].includes(p.kind)){const next=transition(s,{type:'saveIssue'});if(dirty(next)){next.pending=null;return next;}next.pending=p;return transition(next,{type:'resolve',choice:'discard'});}
        if(p.kind==='switchActive'){s.pending=null;return transition(s,{type:'resume',id:p.id,confirmReplace:true});}
        if(p.kind==='deleteIssue'){s.pending=null;return transition(s,{type:'deleteIssueConfirmed',id:p.id});}
        if(p.kind==='staleShare'){s.pending=null;if(event.choice==='regenerate')return transition(s,{type:'export'});if(event.choice==='shareOld')s.screen='share';break;}
        if(p.kind==='finish'){s.pending=null;return transition(s,{type:'finish',id:p.id,confirmed:true});}
        if(p.kind==='leaveCapture'&&event.choice==='save'){let next=s;if(!next.capture?.reachedSave){next.pending=null;next.notice='系统没有到达保存动作；请先核对可用副本或重新截图，不能显示保图成功。';return next;}if(!next.capture.received)next=transition(next,{type:'receiveCapture'});next=transition(next,{type:'saveCapture'});if(!next.capture?.saved){next.pending=null;return next;}next.pending=null;navigate(next,p.screen);return next;}
        if(p.kind==='leaveCapture'){s.capture=null;s.pending=null;navigate(s,p.screen);break;}
        s.editing=null;s.pending=null;
        if(p.kind==='deleteIssueDraft')return transition(s,{type:'deleteIssue',id:p.id});
        if(p.kind==='openIssue')return transition(s,{type:'openIssue',id:p.id});
        navigate(s,p.screen);break;
      }
      default: throw new Error(`Unknown UX event: ${event.type}`);
    }
    return s;
  }
  globalThis.QAClipbookUX={makeState,transition,dirty,count};
})();
