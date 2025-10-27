@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Manage User Data File'
define view entity ZI_DATA_FACODE
  as select from ztb_fa_cc
  association        to parent ZR_FACODE_UPL as _File         on  $projection.UuidUpl = _File.Uuid
                                                              and $projection.EndUser = _File.EndUser
                                                              and $projection.Cnt     = _File.ZCount
  association [0..1] to ZI_USR_FA_VH         as _BusinessUser on  $projection.EndUser = _BusinessUser.BusinessPartner
{

  key ztb_fa_cc.uuid                  as Uuid,
      ztb_fa_cc.uh_fo_code            as UhFoCode,
      ztb_fa_cc.uh_fo_name            as UhFoName,
      ztb_fa_cc.rcuh_fo_code          as RcuhFoCode,
      ztb_fa_cc.rcuh_fo_name          as RcuhFoName,
      ztb_fa_cc.rcuh_discipline_code  as RcuhDisciplineCode,
      ztb_fa_cc.notes                 as Notes,
      ztb_fa_cc.rcuh_proj             as RcuhProj,
      ztb_fa_cc.active                as Active,
      @Semantics.user.createdBy: true
      ztb_fa_cc.created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      ztb_fa_cc.created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      ztb_fa_cc.local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      ztb_fa_cc.local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      ztb_fa_cc.last_changed_at       as LastChangedAt,
      ztb_fa_cc.uuid_api              as UuidApi,
      ztb_fa_cc.uuid_upl              as UuidUpl,
      ztb_fa_cc.end_user              as EndUser,
      ztb_fa_cc.filename              as Filename,
      ztb_fa_cc.cnt                   as Cnt,
      ztb_fa_cc.zindex                as Zindex,

      _File,
      _BusinessUser
}
