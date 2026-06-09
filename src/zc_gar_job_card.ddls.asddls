@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption for GARMENT JOB CARD'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@UI.headerInfo:{
    typeName: 'Sales Order',
    typeNamePlural: 'Sales Order',
    title:{ type: #STANDARD, value: 'Salesorder' } }
define root view entity ZC_GAR_JOB_CARD  
provider contract transactional_query
as projection on ZI_GAR_JOB_CARD
{
      @UI.facet: [{ id : 'Salesorder',
      purpose: #STANDARD,
      type: #IDENTIFICATION_REFERENCE,
      label: 'Sales Order',
      position: 10 }]
      @UI.lineItem:       [{ position: 10, label: 'Sales Order' },{ type: #FOR_ACTION , dataAction: 'ZPRINT', label: 'Generate Print'}]
      @UI.identification: [{ position: 10, label: 'Sales Order' }]
      @UI.selectionField: [{ position: 10 }]
    key Salesorder,
              @UI.lineItem:       [{ position: 20, label: 'Sales Order Item' }]
      @UI.identification: [{ position: 20, label: 'Sales Order Item' }]
      @UI.selectionField: [{ position: 20 }]
    key Salesorderitem,
              @UI.lineItem:       [{ position: 30, label: 'Material BOM Varient' }]
      @UI.identification: [{ position: 30, label: 'Material BOM Varient' }]
      @UI.selectionField: [{ position: 30 }]
    Materialbomvarient,
    base64,
    m_ind
}
