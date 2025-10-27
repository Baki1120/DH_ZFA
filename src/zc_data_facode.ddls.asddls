@EndUserText.label: 'Data FA Code'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@Metadata.allowExtensions: true
define view entity ZC_DATA_FACODE
  as projection on ZI_DATA_FACODE
{
      @Search.defaultSearchElement: true
  key Uuid,
      UhFoCode,
      UhFoName,
      RcuhFoCode,
      RcuhFoName,
      RcuhDisciplineCode,
      Notes,
      RcuhProj,
      Active,
      CreatedBy,
      CreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      UuidApi,
      UuidUpl,
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: ['PersonFullName']
      EndUser,
      @EndUserText.label: 'User name'
      @Semantics.text: true
      @UI.hidden: true
      _BusinessUser.FullName as PersonFullName,
      Filename,
      Cnt,
      Zindex,
      /* Associations */
      _File : redirected to parent ZC_FACODE_UPL,
      _BusinessUser
}
