@AbapCatalog.sqlViewName: 'ZZVDELQTY'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Delqty'
@Metadata.ignorePropagatedAnnotations: true
define view ZV_DELQTY
  as select from    I_BillingDocumentItem  as BillingDocItem
    left outer join I_DeliveryDocumentItem as DeliveryDocItem on  BillingDocItem.ReferenceSDDocument         = DeliveryDocItem.DeliveryDocument
                                                              and BillingDocItem.ReferenceSDDocumentItem     = DeliveryDocItem.DeliveryDocumentItem
                                                              and BillingDocItem.ReferenceSDDocumentCategory = 'J'
{
  key BillingDocItem.BillingDocument,
  key BillingDocItem.BillingDocumentItem,
      DeliveryDocItem.DeliveryQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'DeliveryQuantityUnit'
      sum(DeliveryDocItem.ActualDeliveryQuantity) as TotalDeliveryQuantity
      // other fields...
}
group by
  BillingDocItem.BillingDocument,
  BillingDocItem.BillingDocumentItem,
  DeliveryDocItem.DeliveryQuantityUnit
