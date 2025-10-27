@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@EndUserText.label: 'FA Code Conversion'
define root view entity ZR_TB_FA_CC
  as select from ztb_fa_cc as CodeConversion
  association [0..1] to ZI_USR_PI_VH as _BusinessUser on $projection.CreatedBy = _BusinessUser.BusinessPartner
{
  key uuid                  as Uuid,
      uh_fo_code            as UhFoCode,
      uh_fo_name            as UhFoName,
      rcuh_fo_code          as RcuhFoCode,
      rcuh_fo_name          as RcuhFoName,
      rcuh_discipline_code  as RcuhDisciplineCode,
      notes                 as Notes,
      rcuh_proj             as RcuhProject,
      active                as Active,
      case when uuid_api is not initial
        then cast( 'Created by API' as abap.char( 100 ) )
        else cast( _BusinessUser.FullName as abap.char( 100 ) )
        end                 as CreatedByUser,
      uuid_api              as UuidApi,
     // @Semantics.user.createdBy: true
      @EndUserText.quickInfo: 'QuickView'
      @ObjectModel.foreignKey.association: '_BusinessUser'
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      _BusinessUser

}
