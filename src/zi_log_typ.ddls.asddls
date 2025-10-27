@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Status Value Help'
@Search.searchable: true
define view entity ZI_LOG_TYP
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZLOG_TYP' )
{
      @UI.lineItem: [{ position: 10, importance: #HIGH }]
      @UI.hidden: true
  key domain_name,
      @UI.hidden: true
      @UI.lineItem: [{ position: 20, importance: #MEDIUM }]
  key value_position,
      @UI.lineItem: [{ position: 30, importance: #MEDIUM }]
      @Semantics.language: true
  key language,
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: ['LogTyp']
      @UI.lineItem: [{ position: 40, importance: #HIGH, label: 'Type' }]
      @UI.identification: [{ label: 'Type' }]
      value_low as LogTyp,
      @UI.lineItem: [{ position: 50, importance: #MEDIUM, label: 'Description' }]
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @Semantics.text: true
      @EndUserText.label: 'Status'
      text      as description
}
