@ObjectModel.query.implementedBy: 'ABAP:YCL_CDS_FA_ENTITY'
@EndUserText.label: 'Custom Entity Fiscal Admin'
@ObjectModel.dataCategory: #VALUE_HELP

define root custom entity ZI_GET_FA_DATA

{
      @ObjectModel.text.element: ['RcuhFoName']
  key RcuhFoCode : abap.char(10);
      RcuhFoName : abap.char(100);

}
