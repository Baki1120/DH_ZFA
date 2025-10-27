@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View data FA Code'

define view entity ZI_VIEW_FACODE
  as select from ztb_view_facode
  association        to parent ZR_FACODE_UPL as _File         on  $projection.UploadUuid = _File.Uuid
                                                              and $projection.EndUser    = _File.EndUser
                                                              and $projection.Cnt        = _File.ZCount
  association [0..1] to ZI_USR_FA_VH         as _BusinessUser on  $projection.EndUser = _BusinessUser.BusinessPartner
{
  key ztb_view_facode.view_uuid             as ViewUuid,
      ztb_view_facode.upload_uuid           as UploadUuid,
      ztb_view_facode.end_user              as EndUser,
      ztb_view_facode.cnt                   as Cnt,
      ztb_view_facode.uh_fo_code            as UhFoCode,
      ztb_view_facode.uh_fo_name            as UhFoName,
      ztb_view_facode.rcuh_fo_code          as RcuhFoCode,
      ztb_view_facode.rcuh_fo_name          as RcuhFoName,
      ztb_view_facode.rcuh_discipline_code  as RcuhDisciplineCode,
      ztb_view_facode.notes                 as Notes,
      ztb_view_facode.rcuh_proj             as RcuhProj,
      ztb_view_facode.active                as Active,
      @Semantics.user.createdBy: true
      ztb_view_facode.created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      ztb_view_facode.created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      ztb_view_facode.local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      ztb_view_facode.local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      ztb_view_facode.last_changed_at       as LastChangedAt,
      _File,
      _BusinessUser


}
