@AbapCatalog.sqlViewName: 'ZVDELIVERED'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Delivered Qty'
@Metadata.ignorePropagatedAnnotations: true
define view ZV_DELIVEREDQTY
  as select from I_SalesDocumentItem    as a
    inner join   I_DeliveryDocumentItem as b on  a.SalesDocument     = b.ReferenceSDDocument
                                             and a.SalesDocumentItem = b.ReferenceSDDocumentItem
{
  key a.SalesDocument,
  key a.SalesDocumentItem,
      a.OrderQuantityUnit           as uomm,
      @Semantics.quantity.unitOfMeasure: 'UOMM'
      a.OrderQuantity,
      b.DeliveryQuantityUnit        as uom,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      sum(b.ActualDeliveryQuantity) as deliveredqty
}
group by
  a.SalesDocument,
  a.SalesDocumentItem,
  a.OrderQuantityUnit,
  a.OrderQuantity,
  b.DeliveryQuantityUnit
