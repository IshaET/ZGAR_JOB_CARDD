@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface for GARMENT JOB CARD'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true
define root view entity ZI_GAR_JOB_CARD 
as select from I_SalesOrderItem as a 
left outer join zdb_gar_job_card as b
on a.SalesOrder = b.salesorder
and a.SalesOrderItem = b.salesorderitem
{
    key a.SalesOrder as Salesorder,
    key a.SalesOrderItem as Salesorderitem,
    b.materialbomvarient as Materialbomvarient,
    b.base64 ,
    b.m_ind 
}
