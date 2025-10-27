@Metadata.allowExtensions: true
@EndUserText.label: 'FA Code Conversion'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
define root view entity ZC_TB_FA_CC
  provider contract transactional_query
  as projection on ZR_TB_FA_CC
  association [0..*] to ZC_FA_CC_LOG as _ChangeDocs on $projection.Uuid = _ChangeDocs.objectid
{
  key Uuid,
      @Search.defaultSearchElement: true
      UhFoCode,
      UhFoName,
      RcuhFoCode,
      RcuhFoName,
      RcuhDisciplineCode,
      Notes,
      RcuhProject,
      Active,
      UuidApi,
      CreatedByUser,
//      @Search.defaultSearchElement: true
//      @ObjectModel.text.element: ['PersonFullName']
      CreatedBy,
      CreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      @EndUserText.label: 'User name'
      @Semantics.text: true
      @UI.hidden: true
      _BusinessUser.FullName as PersonFullName,
      _BusinessUser,
      _ChangeDocs

}
