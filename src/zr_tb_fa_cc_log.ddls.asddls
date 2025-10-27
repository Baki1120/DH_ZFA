@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
@EndUserText.label: 'Code Conversion Log'
define root view entity ZR_TB_FA_CC_LOG
  as select from ztb_fa_cc_log as CodeConversionLog
  association [0..1] to ZI_LOG_TYP as _LogTyp    on  $projection.Type = _LogTyp.LogTyp
                                                 and _LogTyp.language = $session.system_language

  association [0..1] to ZFA_STA_VH as _LogStatus on  $projection.Status  = _LogStatus.Status
                                                 and _LogStatus.language = $session.system_language
{
  key CodeConversionLog.uuid                  as Uuid,
      CodeConversionLog.type                  as Type,
      CodeConversionLog.uh_fo_code            as UhFoCode,
      CodeConversionLog.uh_fo_name            as UhFoName,
      CodeConversionLog.rcuh_fo_code          as RcuhFoCode,
      CodeConversionLog.rcuh_fo_name          as RcuhFoName,
      CodeConversionLog.rcuh_discipline_code  as RcuhDisciplineCode,
      CodeConversionLog.notes                 as Notes,
      CodeConversionLog.rcuh_proj             as RcuhProject,
      CodeConversionLog.active                as Active,
      CodeConversionLog.message               as Message,
      CodeConversionLog.status                as Status,

      case CodeConversionLog.status
        when ' ' then 2
        when 'S' then 3
        when 'U' then 3
        when 'A' then 3
        when 'R' then 1
        when 'F' then 1
        else 0 end                            as Criticality,

      @Semantics.user.createdBy: true
      CodeConversionLog.created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      CodeConversionLog.created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      CodeConversionLog.local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      CodeConversionLog.local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      CodeConversionLog.last_changed_at       as LastChangedAt,
      _LogTyp,
      _LogStatus

}
