@EndUserText.label: 'View data FA Code'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@Metadata.allowExtensions: true
define view entity ZC_VIEW_FACODE
  as projection on ZI_VIEW_FACODE
{

      @Search.defaultSearchElement: true
  key ViewUuid,
      UploadUuid,
      @ObjectModel.text.element: ['PersonFullName']
      EndUser,
      @EndUserText.label: 'User name'
      @Semantics.text: true
      @UI.hidden: true
      _BusinessUser.FullName as PersonFullName,
      Cnt,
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
      /* Associations */
      _File : redirected to parent ZC_FACODE_UPL,
      _BusinessUser
}
