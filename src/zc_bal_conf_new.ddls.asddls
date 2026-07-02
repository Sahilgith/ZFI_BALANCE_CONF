@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption for BAL CONF NEW'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S, 
    dataClass: #MIXED
}
@UI.headerInfo: {
    typeName: 'Balance Confirmation Letter',
    typeNamePlural: 'Balance Confirmation Letter'
}
@UI.presentationVariant: [{
    sortOrder: [{
        by: 'Customer',
        direction: #DESC
    }]
}]
@UI.selectionPresentationVariant: [{
    presentationVariantQualifier: 'Default'
}]

define root  view entity ZC_BAL_CONF_NEW 
provider contract transactional_query
as projection on ZI_BAL_CONF_NEW
{
@UI.lineItem: [
  { position: 10, label: 'CompanyCode' },
  { type: #FOR_ACTION, dataAction: 'ZPRINT', label: 'Generate Print' },
  { type: #FOR_ACTION, dataAction: 'ZSENDMAIL', label: 'Send Mail' }
]
    key Companycode,
    
         @UI.lineItem:       [{ position: 20, label: 'Customer' }]
      @UI.identification: [{ position: 20, label: 'Customer' }]
      @UI.selectionField: [{ position: 20 }]
    key Customer,
//    @UI.lineItem:       [{ position: 30, label: 'Date' }]
//@UI.identification: [{ position: 30, label: 'Date' }]
    postingdateee,
    base64,
    m_ind
}
