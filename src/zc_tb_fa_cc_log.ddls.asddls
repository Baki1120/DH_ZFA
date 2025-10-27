@Metadata.allowExtensions: true
@EndUserText.label: 'Code Conversion Log'
@AccessControl.authorizationCheck: #CHECK
define root view entity ZC_TB_FA_CC_LOG
  provider contract transactional_query
  as projection on ZR_TB_FA_CC_LOG
{
  key Uuid,
      @ObjectModel.text.element: [ 'TypeText' ]
      Type,
      @EndUserText.label: 'Type'
      @Semantics.text: true
      @UI.hidden: true
      _LogTyp.description  as TypeText,
      UhFoCode,
      UhFoName,
      RcuhFoCode,
      RcuhFoName,
      RcuhDisciplineCode,
      Notes,
      RcuhProject,
      @UI.hidden: true
      Criticality,
      Active,
      Message,
      @EndUserText.label: 'Status'
      @Semantics.text: true
      @UI.hidden: true
      _LogStatus.FALogText as FALogText,
      @ObjectModel.text.element: [ 'FALogText' ]
      Status,
      CreatedBy,
      CreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      _LogTyp

}
