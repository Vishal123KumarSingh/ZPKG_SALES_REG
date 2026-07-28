@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface ~ Sales Register'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_SALES_REG
  as select distinct from I_BillingDocument              as BillingDoc
    inner join            I_BillingDocumentItem          as BillingDocItem   on BillingDoc.BillingDocument = BillingDocItem.BillingDocument
    left outer join       I_BillingDocumentItemBasic     as itembasic        on  BillingDocItem.BillingDocument     = itembasic.BillingDocument
                                                                             and BillingDocItem.BillingDocumentItem = itembasic.BillingDocumentItem
    left outer join       I_BillingDocumentBasic         as basic            on BillingDocItem.BillingDocument = basic.BillingDocument

    left outer join       I_Customer                     as SoldToCustomer   on BillingDoc.SoldToParty = SoldToCustomer.Customer
    left outer join       I_Customer                     as ShipToCustomer   on BillingDocItem.ShipToParty = ShipToCustomer.Customer
    left outer join       I_Customer                     as BillToCustomer   on BillingDocItem.BillToParty = BillToCustomer.Customer
    left outer join       I_Customer                     as PayerCustomer    on BillingDoc.PayerParty = PayerCustomer.Customer
    left outer join       I_SalesDocument                as SalesDoc         on BillingDocItem.SalesDocument = SalesDoc.SalesDocument
    left outer join       I_SalesDocumentItem            as SalesDocitem     on  BillingDocItem.SalesDocument     = SalesDocitem.SalesDocument
                                                                             and BillingDocItem.SalesDocumentItem = SalesDocitem.SalesDocumentItem
    left outer join       I_SalesContractItem            as i                on  i.SalesContract     = SalesDocitem.ReferenceSDDocument
                                                                             and i.SalesContractItem = SalesDocitem.ReferenceSDDocumentItem
    left outer join       I_SalesQuotationItem           as j                on  j.SalesQuotation     = i.ReferenceSDDocument
                                                                             and j.SalesQuotationItem = i.ReferenceSDDocumentItem

    left outer join       I_SalesDocItemPricingElement   as agentcommisition on  BillingDocItem.SalesDocument     = agentcommisition.SalesDocument
                                                                             and BillingDocItem.SalesDocumentItem = agentcommisition.SalesDocumentItem
                                                                             and agentcommisition.ConditionType   = 'ZBRO'

    left outer join       I_BillingDocItemPrcgElmntBasic as cgst             on  BillingDocItem.BillingDocument     = cgst.BillingDocument
                                                                             and BillingDocItem.BillingDocumentItem = cgst.BillingDocumentItem
                                                                             and cgst.ConditionType                 = 'JOCG'
    left outer join       I_BillingDocItemPrcgElmntBasic as sgst             on  BillingDocItem.BillingDocument     = sgst.BillingDocument
                                                                             and BillingDocItem.BillingDocumentItem = sgst.BillingDocumentItem
                                                                             and sgst.ConditionType                 = 'JOSG'
    left outer join       I_BillingDocItemPrcgElmntBasic as Igst             on  BillingDocItem.BillingDocument     = Igst.BillingDocument
                                                                             and BillingDocItem.BillingDocumentItem = Igst.BillingDocumentItem
                                                                             and Igst.ConditionType                 = 'JOIG'
    left outer join       I_SalesDocItemPricingElement   as freight          on  BillingDocItem.SalesDocument     = freight.SalesDocument
                                                                             and BillingDocItem.SalesDocumentItem = freight.SalesDocumentItem
                                                                             and freight.ConditionType            = 'ZFRE'
    left outer join       I_BillingDocItemPrcgElmntBasic as tcs              on  BillingDocItem.BillingDocument     =  tcs.BillingDocument
                                                                             and BillingDocItem.BillingDocumentItem =  tcs.BillingDocumentItem
                                                                             and (
                                                                                tcs.ConditionType                   =  'JTC1'
                                                                                or tcs.ConditionType                =  'JTC2'
                                                                                or tcs.ConditionType                =  'JTCT'
                                                                              )
                                                                             and tcs.ConditionAmount                <> 0.00
    left outer join       I_SalesDocItemPricingElement   as compcess         on  BillingDocItem.SalesDocument     =  compcess.SalesDocument
                                                                             and BillingDocItem.SalesDocumentItem =  compcess.SalesDocumentItem
                                                                             and compcess.ConditionType           =  'ZCES'
                                                                             and compcess.ConditionAmount         <> 0.00
    left outer join       I_SalesDocItemPricingElement   as srate            on  BillingDocItem.SalesDocument     =  srate.SalesDocument
                                                                             and BillingDocItem.SalesDocumentItem =  srate.SalesDocumentItem
                                                                             and srate.ConditionType              =  'ZPR0'
                                                                             and srate.ConditionAmount            <> 0.00

    inner join            I_BillingDocItemPrcgElmntBasic as inv              on  inv.BillingDocument     =  BillingDoc.BillingDocument
                                                                             and inv.BillingDocumentItem =  BillingDocItem.BillingDocumentItem
                                                                             and inv.ConditionType       =  'ZPR0'
                                                                             and inv.GLAccount           is not null
                                                                             and inv.GLAccount           <> ''
                                                                             and inv.GLAccount           <> '0000000000'

    left outer join       I_BillingDocItemPrcgElmntBasic as diff             on  diff.BillingDocument     = BillingDoc.BillingDocument
                                                                             and diff.BillingDocumentItem = BillingDocItem.BillingDocumentItem
                                                                             and diff.ConditionType       = 'ZPR1'

    left outer join       I_BillingDocItemPrcgElmntBasic as inspect          on  inspect.BillingDocument     = BillingDoc.BillingDocument
                                                                             and inspect.BillingDocumentItem = BillingDocItem.BillingDocumentItem
                                                                             and (
                                                                                inspect.ConditionType        = 'ZINP'
                                                                                or inspect.ConditionType     = 'ZIPP'
                                                                              )
    left outer join       I_BillingDocItemPrcgElmntBasic as dis             on  dis.BillingDocument     = BillingDoc.BillingDocument
                                                                             and dis.BillingDocumentItem = BillingDocItem.BillingDocumentItem
                                                                             and dis.ConditionType       = 'D100'
    left outer join       I_Plant                        as Plant            on BillingDocItem.Plant = Plant.Plant
    left outer join       I_Product                      as Product          on BillingDocItem.Product = Product.Product
    left outer join       I_IN_ElectronicDocTransptRegn  as EWayBill         on BillingDoc.BillingDocument = EWayBill.ElectronicDocSourceKey
    left outer join       I_DeliveryDocument             as deliverydoc      on  deliverydoc.DeliveryDocument               = BillingDocItem.ReferenceSDDocument
                                                                             and BillingDocItem.ReferenceSDDocumentCategory = 'J'
    left outer join       I_DeliveryDocumentItem         as deliverydocitem  on  deliverydocitem.DeliveryDocument           = BillingDocItem.ReferenceSDDocument
                                                                             and deliverydocitem.DeliveryDocumentItem       = BillingDocItem.ReferenceSDDocumentItem
                                                                             and BillingDocItem.ReferenceSDDocumentCategory = 'J'
    left outer join       ZV_DELIVEREDQTY                as orderopenqty     on  orderopenqty.SalesDocument     = deliverydocitem.ReferenceSDDocument
                                                                             and orderopenqty.SalesDocumentItem = deliverydocitem.ReferenceSDDocumentItem
    left outer join       I_ProductPlantBasic            as prdplnt          on  prdplnt.Product = BillingDocItem.Material
                                                                             and prdplnt.Plant   = BillingDocItem.Plant
    left outer join       I_JournalEntry                 as je               on  je.AccountingDocument = BillingDoc.AccountingDocument
                                                                             and je.FiscalYear         = BillingDoc.FiscalYear
    left outer join       I_BillingDocumentPartner       as agent            on  agent.BillingDocument = BillingDoc.BillingDocument
                                                                             and agent.PartnerFunction = 'ZB'
    left outer join       I_Customer                     as agentname        on agentname.Customer = agent.Customer
    left outer join       I_DeliveryStatusText           as deliverystatus   on  deliverystatus.DeliveryStatus = deliverydoc.OverallSDProcessStatus
                                                                             and deliverystatus.Language       = 'E'
    left outer join       I_OverallSDProcessStatusText   as orderstatus      on  orderstatus.OverallSDProcessStatus = SalesDoc.OverallSDProcessStatus
                                                                             and orderstatus.Language               = 'E'
    left outer join       I_OverallBillingStatusText     as invoicestatus    on  invoicestatus.OverallBillingStatus = BillingDoc.OverallBillingStatus
                                                                             and invoicestatus.Language             = 'E'
    left outer join       zdt_gatehead                   as ghead            on ghead.taxinvoice = BillingDoc.BillingDocument

{
  key    BillingDoc.BillingDocument,
  key    BillingDocItem.BillingDocumentItem,
         concat('https://my439367.s4hana.cloud.sap/ui#BillingDocument-changeBillingDocument?BillingDocument=',
                BillingDoc.BillingDocument)                                                                                                                          as BillingDocumentURL,
         BillingDoc.BillingDocumentDate,
         BillingDocItem.Plant,
         Plant.PlantName,
         BillingDocItem.StorageLocation,
         BillingDocItem.Batch,
         BillingDoc.SoldToParty,
         SoldToCustomer.BPCustomerFullName                                                                                                                           as SoldToPartyName,
         BillingDocItem.ShipToParty,
         ShipToCustomer.BPCustomerFullName                                                                                                                           as ShipToPartyName,
         ShipToCustomer.TaxNumber3                                                                                                                                   as ShipToGSTIN,
         ShipToCustomer.Region                                                                                                                                       as ShipToStateCode,
         ShipToCustomer.StreetName                                                                                                                                   as ShipToStreet,
         ShipToCustomer.CityName                                                                                                                                     as ShipToCity,
         ShipToCustomer.PostalCode                                                                                                                                   as ShipToPostalCode,
         ShipToCustomer.Region                                                                                                                                       as ShipToStateCodeGST,
         ShipToCustomer.Country                                                                                                                                      as ShipToCountry,
         substring(ShipToCustomer.TaxNumber3, 3, 10)                                                                                                                 as ShipToPAN,
         BillingDocItem.BillToParty,
         BillToCustomer.BPCustomerFullName                                                                                                                           as BillToPartyName,
         BillToCustomer.StreetName                                                                                                                                   as BillToStreet,
         BillToCustomer.CityName                                                                                                                                     as BillToCity,
         BillToCustomer.PostalCode                                                                                                                                   as BillToPostalCode,
         BillToCustomer.Region                                                                                                                                       as BillToRegion,
         BillToCustomer.Country                                                                                                                                      as BillToCountry,
         case
           when ShipToCustomer.CustomerAccountGroup = 'ZGOV'
           then ShipToCustomer.TaxNumber3
           else BillToCustomer.TaxNumber3
         end                                                                                                                                                         as soldToGSTIN,
         substring(BillToCustomer.TaxNumber3, 3, 10)                                                                                                                 as BillToPAN,
         BillingDoc.PayerParty,
         PayerCustomer.BPCustomerFullName                                                                                                                            as PayerName,
         agentcommisition.ConditionCurrency                                                                                                                          as agentUOM,
         @Semantics.amount.currencyCode: 'agentuom'
         agentcommisition.ConditionAmount                                                                                                                            as agentcommition,
         SalesDoc.PurchaseOrderByCustomer                                                                                                                            as PurchaseOrderNo,
         SalesDoc.SalesDocumentType                                                                                                                                  as SODocType,
         BillingDocItem.SalesDocument,
         BillingDocItem.SalesDocumentItem                                                                                                                            as OrderItem,
         SalesDoc.SalesDocumentDate                                                                                                                                  as OrderDate,
         SalesDocitem.OrderQuantityUnit                                                                                                                              as qtyuom,

         j.ReferenceSDDocument                                                                                                                                       as salesinq,
         j.ReferenceSDDocumentItem                                                                                                                                   as salesinqitem,
         j.SalesQuotation,
         j.SalesQuotationItem,
         i.SalesContract,
         i.SalesContractItem,

         basic.YY1_BillSubmissionDate_BDH,
         basic.YY1_BilltoPayingAuthor_BDH,
         basic.YY1_CO6_BDH                                                                                                                                           as yy1_co6date_bdh,
         basic.YY1_CO7Date_BDH,
         basic.YY1_EDispatchNote_BDH,
         basic.YY1_EdispatchNoteDate_BDH,
         basic.YY1_LDDeduction_BDHC,
         @Semantics.amount.currencyCode: 'YY1_LDDeduction_BDHC'
         basic.YY1_LDDeduction_BDH,
         basic.YY1_RNote_BDH,
         basic.YY1_RNoteDate_BDH,
         basic.YY1_RailwayReceivingDa_BDH,
         basic.YY1_SDDeduduction_BDHC,
         @Semantics.amount.currencyCode: 'YY1_SDDeduduction_BDHC'
         basic.YY1_SDDeduduction_BDH,
         basic.YY1_WarrantyDeductionA_BDHC,
         @Semantics.amount.currencyCode: 'YY1_WarrantyDeductionA_BDHC'
         basic.YY1_WarrantyDeductionA_BDH,
         basic.YY1_WarrantyId_BDH,
         basic.YY1_Remarks_BDH,

         @DefaultAggregation: #SUM
         case
         when BillingDoc.CancelledBillingDocument  is not initial
         then
         cast( ( SalesDocitem.OrderQuantity * ( -1 ) ) as abap.dec( 23 , 3 ) )
         else cast(  SalesDocitem.OrderQuantity  as abap.dec( 23 , 3 ) )     end                                                                                     as OrderQuantity,

         cast(cast( srate.ConditionRateValue as abap.dec(23,2))  as abap.char(30) )                                                                                  as salesRate,
         SalesDocitem.TransactionCurrency                                                                                                                            as amtuom,

         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
             or BillingDoc.BillingDocumentType = 'G2'
             or BillingDoc.BillingDocumentType = 'CBRE'
           then
             cast( ( cast( srate.ConditionAmount as abap.dec(23,2) ) * -1 ) as abap.dec(23,2) )
           else
             cast( srate.ConditionAmount as abap.dec(23,2) )
         end                                                                                                                                                         as BaseAmountSales,

         @DefaultAggregation: #SUM
         case
         when BillingDoc.CancelledBillingDocument  is not initial
         then cast(  ( cast( freight.ConditionAmount as abap.dec(23,2) ) * ( -1 ) )  as abap.dec( 23 , 2 )  )
         else  cast(  freight.ConditionAmount      as abap.dec( 23 , 2 )  )        end                                                                               as FreightChargeSales,

         BillingDocItem.ReferenceSDDocument                                                                                                                          as DeliveryNo,
         BillingDocItem.ReferenceSDDocumentItem                                                                                                                      as DeliveryItem,
         deliverydoc.ActualGoodsMovementDate                                                                                                                         as deliverydate,
         BillingDocItem.Product                                                                                                                                      as material,
         Product.ProductGroup,
         BillingDocItem.BillingDocumentItemText,
         BillingDocItem.BillingQuantityUnit                                                                                                                          as uom,

         -- Invoiced BillingQuantity is forced negative for CBRE, G2 and Cancelled documents
         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
             or BillingDoc.BillingDocumentType = 'G2'
             or BillingDoc.BillingDocumentType = 'CBRE'
           then cast( ( abs( BillingDocItem.BillingQuantity ) * -1 ) as abap.dec( 23 , 3 ) )
           else cast( BillingDocItem.BillingQuantity as abap.dec( 23 , 3 ) )  
         end                                                                                                                                                         as BillingQuantity,
         BillingDocItem.TransactionCurrency                                                                                                                          as CURRUOM,

         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
             or BillingDoc.BillingDocumentType = 'G2'
             or BillingDoc.BillingDocumentType = 'CBRE'
           then
             cast( ( coalesce( cast(diff.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) * -1 ) as abap.dec(23,2) )
           else
             coalesce( cast(diff.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) )
         end                                                                                                                                                         as differenceamt,

         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
             or BillingDoc.BillingDocumentType = 'G2'
             or BillingDoc.BillingDocumentType = 'CBRE'
           then
             cast( ( ( cast( inv.ConditionAmount as abap.dec(23,2) ) + coalesce( cast(diff.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) ) * -1 ) as abap.dec(23,2) )
           else
             cast( ( cast( inv.ConditionAmount as abap.dec(23,2) ) + coalesce( cast(diff.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) ) as abap.dec(23,2) )
         end                                                                                                                                                         as NetAmount,

         -- NEW FIELD: discount (Always forced strictly negative with absolute wrapper)
         @DefaultAggregation: #SUM
         cast( abs( coalesce( cast( dis.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) ) ) * -1 as abap.dec(23,2) )                              as discount,

         cast(cast( inv.ConditionRateValue as abap.dec(23,2))   as abap.char(30))                                                                                    as invrate,
         cast( cast(  cgst.ConditionRateValue    as abap.dec( 15,2 )     )    as abap.char(30))                                                                      as CGSTRATE,

         case
                    when BillingDoc.BillingDocumentType = 'G2'
                      or BillingDoc.BillingDocumentType = 'CBRE'
                    then
                      cast( ( abs( cast( cgst.ConditionAmount as abap.dec(23,2) ) ) * -1 ) as abap.dec( 23, 2 ) )
                    when BillingDoc.CancelledBillingDocument is not initial
                    then
                      cast( ( abs( cast( cgst.ConditionAmount as abap.dec(23,2) ) ) * -1 ) as abap.dec( 23, 2 ) )
                    when BillingDoc.CancelledBillingDocument is initial
                    then
                      cast( abs( cast( cgst.ConditionAmount as abap.dec(23,2) ) ) as abap.dec( 23, 2 ) )
                    else cast( 0 as abap.dec( 23, 2 ) )
                  end                                                                                                                                                as CGSTvalue,

         cast( cast( sgst.ConditionRateValue       as abap.dec( 15,2 )  )  as abap.char(30) )                                                                        as SGSTRATE,

         case
                    when BillingDoc.BillingDocumentType = 'G2'
                      or BillingDoc.BillingDocumentType = 'CBRE'
                    then
                      cast( ( abs( cast( sgst.ConditionAmount as abap.dec(23,2) ) ) * -1 ) as abap.dec( 23, 2 ) )
                    when BillingDoc.CancelledBillingDocument is not initial
                    then
                      cast( ( abs( cast( sgst.ConditionAmount as abap.dec(23,2) ) ) * -1 ) as abap.dec( 23, 2 ) )
                    when BillingDoc.CancelledBillingDocument is initial
                    then
                      cast( abs( cast( sgst.ConditionAmount as abap.dec(23,2) ) ) as abap.dec( 23, 2 ) )
                    else cast( 0 as abap.dec( 23, 2 ) )
                  end                                                                                                                                                as SGSTvalue,

         cast( cast(  Igst.ConditionRateValue  as abap.dec( 15,2 ) )   as abap.char(30) )                                                                            as IGSTRATE,

         case
                    when BillingDoc.BillingDocumentType = 'G2'
                      or BillingDoc.BillingDocumentType = 'CBRE'
                    then
                      cast( ( abs( cast( Igst.ConditionAmount as abap.dec(23,2) ) ) * -1 ) as abap.dec( 23, 2 ) )
                    when BillingDoc.CancelledBillingDocument is not initial
                    then
                      cast( ( abs( cast( Igst.ConditionAmount as abap.dec(23,2) ) ) * -1 ) as abap.dec( 23, 2 ) )
                    when BillingDoc.CancelledBillingDocument is initial
                    then
                      cast( abs( cast( Igst.ConditionAmount as abap.dec(23,2) ) ) as abap.dec( 23, 2 ) )
                    else cast( 0 as abap.dec( 23, 2 ) )
                  end                                                                                                                                                as IGSTvalue,

         cast( cast ( tcs.ConditionRateValue    as abap.dec( 15,2 )     )  as abap.char(30) )                                                                        as tcsrate,

         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
             or BillingDoc.BillingDocumentType = 'G2'
             or BillingDoc.BillingDocumentType = 'CBRE'
           then cast( ( abs( cast( tcs.ConditionAmount as abap.dec(23,2) ) ) * -1 ) as abap.dec( 23, 2 ) )
           else cast( coalesce( cast( tcs.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) ) as abap.dec( 23, 2 ) )  
         end                                                                                                                                                         as Tcsvalue,

         -- Corrected and Cleansed compcessamt block
         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
            and SalesDocitem.OrderQuantity is not initial
           then
             cast( ( ( cast( compcess.ConditionAmount as abap.dec(23,2) ) / cast( SalesDocitem.OrderQuantity as abap.dec(23,3) ) ) * cast( BillingDocItem.BillingQuantity as abap.dec(23,3) ) * ( -1 ) ) as abap.dec(23,2) )

           when SalesDocitem.OrderQuantity is not initial
           then
             cast( ( ( cast( compcess.ConditionAmount as abap.dec(23,2) ) / cast( SalesDocitem.OrderQuantity as abap.dec(23,3) ) ) * cast( BillingDocItem.BillingQuantity as abap.dec(23,3) ) ) as abap.dec(23,2) )

           else cast( 0 as abap.dec(23,2) )
         end                                                                                                                                                         as compcessamt,

         cast( cast( freight.ConditionRateValue      as abap.dec( 15,2 ) ) as abap.char(30) )                                                                        as freightrate,

         -- Corrected and Cleansed freightamt block
         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
            and SalesDocitem.OrderQuantity is not initial
           then
             cast( ( ( cast( freight.ConditionAmount as abap.dec(23,2) ) / cast( SalesDocitem.OrderQuantity as abap.dec(23,3) ) ) * cast( BillingDocItem.BillingQuantity as abap.dec(23,3) ) * ( -1 ) ) as abap.dec(23,2) )

           when SalesDocitem.OrderQuantity is not initial
           then
             cast( ( ( cast( freight.ConditionAmount as abap.dec(23,2) ) / cast( SalesDocitem.OrderQuantity as abap.dec(23,3) ) ) * cast( BillingDocItem.BillingQuantity as abap.dec(23,3) ) ) as abap.dec(23,2) )

           else cast( 0 as abap.dec(23,2) )
         end                                                                                                                                                         as freightamt,

         cast( cast( inspect.ConditionRateValue as abap.dec(15,2) ) as abap.char(30) )                                                                               as inspectionrate,

         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
             or BillingDoc.BillingDocumentType = 'G2'
             or BillingDoc.BillingDocumentType = 'CBRE'
           then
             cast( ( coalesce( cast(inspect.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) * -1 ) as abap.dec(23,2) )
           else
             coalesce( cast(inspect.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) )
         end                                                                                                                                                         as inspectionamt,


         -- Total Taxable Amount = Base Amount (Net) + Freight + Inspection + Discount (Protected & Type-Safe)
         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
             or BillingDoc.BillingDocumentType = 'G2'
             or BillingDoc.BillingDocumentType = 'CBRE'
           then   
             cast(
               (
                 /* Base Amount absolute wrapper */
                 abs( cast( ( coalesce( cast(inv.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) + coalesce( cast(diff.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) ) as abap.dec(23,2) ) )
                 +
                 /* Freight amount absolute wrapper */
                 abs(
                   case
                     when SalesDocitem.OrderQuantity is not initial and SalesDocitem.OrderQuantity <> 0
                     then cast( ( ( coalesce( cast(freight.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) / cast( SalesDocitem.OrderQuantity as abap.dec(23,3) ) ) * cast( BillingDocItem.BillingQuantity as abap.dec(23,3) ) ) as abap.dec(23,2) )
                     else cast( 0.00 as abap.dec(23,2) )
                   end
                 )
                 +
                 /* Inspection Amount absolute wrapper */
                 abs( coalesce( cast(inspect.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) )
                 -
                 /* Discount absolute wrapper (reduces the taxable sum) */
                 abs( coalesce( cast(dis.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) )
               ) * -1 as abap.dec(23,2)
             )
           else
             /* Standard processing path (Normal Invoice) */
             cast(
               (
                 cast( ( coalesce( cast(inv.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) + coalesce( cast(diff.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) ) as abap.dec(23,2) )
                 +
                 case
                   when SalesDocitem.OrderQuantity is not initial and SalesDocitem.OrderQuantity <> 0
                   then cast( ( ( coalesce( cast(freight.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) / cast( SalesDocitem.OrderQuantity as abap.dec(23,3) ) ) * cast( BillingDocItem.BillingQuantity as abap.dec(23,3) ) ) as abap.dec(23,2) )
                   else cast( 0.00 as abap.dec(23,2) )
                 end
                 +
                 coalesce( cast(inspect.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) )
                 +
                 /* Discount addition (adds standard negative value to reduce total taxable amt) */
                 coalesce( cast(dis.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) )
               ) as abap.dec(23,2)
             )
         end                                                                                                                                                         as TotalTaxableAmt,


         -- Total Invoice Amount = Total Taxable Amount + CGST + SGST + IGST + TCS (Protected & Type-Safe)
         @DefaultAggregation: #SUM
         case
           when BillingDoc.CancelledBillingDocument is not initial
             or BillingDoc.BillingDocumentType = 'G2'
             or BillingDoc.BillingDocumentType = 'CBRE'
           then
             cast(
               (
                 /* Base Taxable (Base + Freight + Inspection - Discount) absolutely wrapped */
                 abs( cast( ( coalesce( cast(inv.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) + coalesce( cast(diff.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) ) as abap.dec(23,2) ) )
                 +
                 /* Freight */
                 abs(
                   case
                     when SalesDocitem.OrderQuantity is not initial and SalesDocitem.OrderQuantity <> 0
                     then cast( ( ( coalesce( cast(freight.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) / cast( SalesDocitem.OrderQuantity as abap.dec(23,3) ) ) * cast( BillingDocItem.BillingQuantity as abap.dec(23,3) ) ) as abap.dec(23,2) )
                     else cast( 0.00 as abap.dec(23,2) )
                   end
                 )
                 +
                 /* Inspection */
                 abs( coalesce( cast(inspect.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) )
                 -
                 /* Discount subtracted */
                 abs( coalesce( cast(dis.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) )
                 +
                 /* Absolute CGST */
                 abs( coalesce( cast( cgst.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) ) )
                 +
                 /* Absolute SGST */
                 abs( coalesce( cast( sgst.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) ) )
                 +
                 /* Absolute IGST */
                 abs( coalesce( cast( Igst.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) ) )
                 +
                 /* Absolute TCS */
                 abs( coalesce( cast( tcs.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) ) )
               ) * -1 as abap.dec(23,2)
             )
           else
             /* Standard calculation path (Standard Invoices) */
             cast(
               (
                 /* Base Taxable (Base + Freight + Inspection + Discount) */
                 cast( ( coalesce( cast(inv.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) + coalesce( cast(diff.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) ) as abap.dec(23,2) )
                 +
                 /* Freight */
                 case
                   when SalesDocitem.OrderQuantity is not initial and SalesDocitem.OrderQuantity <> 0
                   then cast( ( ( coalesce( cast(freight.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) ) / cast( SalesDocitem.OrderQuantity as abap.dec(23,3) ) ) * cast( BillingDocItem.BillingQuantity as abap.dec(23,3) ) ) as abap.dec(23,2) )
                   else cast( 0.00 as abap.dec(23,2) )
                 end
                 +
                 /* Inspection */
                 coalesce( cast(inspect.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) )
                 +
                 /* Discount */
                 coalesce( cast(dis.ConditionAmount as abap.dec(23,2)), cast(0.00 as abap.dec(23,2)) )
                 +
                 /* CGST */
                 coalesce( cast( cgst.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) )
                 +
                 /* SGST */
                 coalesce( cast( sgst.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) )
                 +
                 /* IGST */
                 coalesce( cast( Igst.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) )
                 +
                 /* TCS */
                 coalesce( cast( tcs.ConditionAmount as abap.dec(23,2) ), cast( 0.00 as abap.dec(23,2) ) )
               ) as abap.dec(23,2)
             )
         end                                                                                                                                                         as totalinvamt,

         BillingDoc.AccountingDocument,
         je.DocumentDate,
         case BillingDoc.InvoiceClearingStatus when 'A' then 'To be Cleared'
                                               when 'B' then 'Partially Cleared'
                                               when 'C' then 'Fully Cleared'
                                               when '' then 'Not Relevant'
                                               else ''
                                              end                                                                                                                    as InvoiceClearingStatus,
         BillingDoc.BillingDocumentIsCancelled,
         BillingDoc.CancelledBillingDocument,
         SalesDoc.OverallSDProcessStatus,
         deliverydocitem.DeliveryQuantityUnit                                                                                                                        as deluom,

         @DefaultAggregation: #SUM
         case
         when BillingDoc.CancelledBillingDocument  is not initial
         then  cast( ( deliverydocitem.ActualDeliveryQuantity * ( -1 ) )as abap.dec( 23 , 3 )  )
         else
         cast( deliverydocitem.ActualDeliveryQuantity as abap.dec( 23 , 3 )  )    end                                                                                as ActualDeliveryQuantity,
         BillingDoc.OverallBillingStatus,
         deliverydoc.OverallSDProcessStatus                                                                                                                          as deliverystatus,
         prdplnt.ConsumptionTaxCtrlCode,
         ShipToCustomer.Region                                                                                                                                       as PlaceOfSupply,
         agent.Customer                                                                                                                                              as agent,
         agentname.CustomerFullName                                                                                                                                  as agentname,

         @DefaultAggregation: #SUM
         case
         when BillingDoc.CancelledBillingDocument  is not initial
         then cast( ( orderopenqty.OrderQuantity - orderopenqty.deliveredqty * ( -1 )  ) as abap.dec( 23 , 3 )  )
         else
         cast( orderopenqty.OrderQuantity - orderopenqty.deliveredqty  as abap.dec( 23 , 3 )  )  end                                                                 as openqty,

         EWayBill.IN_ElectronicDocEWbillNmbr                                                                                                                         as EWayBillNumber,
         EWayBill.IN_EDocEWbillCreateDate                                                                                                                            as EwayBillDate,
         deliverystatus.DeliveryStatusDescription,
         orderstatus.OverallSDProcessStatusDesc,
         invoicestatus.OverallBillingStatusDesc,
         BillingDoc.DistributionChannel,
         BillingDoc.Division,
         ghead.gatepassno                                                                                                                                            as GatepassNumber,
         SalesDoc.TransactionCurrency                                                                                                                                as SALESUOM,
         basic.YY1_TransporterNameGP_BDH,
         basic.YY1_TransporterGSTIN_G_BDH,
         basic.YY1_LRNumber_BDH,
         basic.YY1_LRDate1_BDH,
         basic.YY1_MotorVehicleNo_BDH,
         basic.YY1_GatepassNo_BDH,
         BillingDoc.BillingDocumentType,
         itembasic.SDDocumentReason
}
where
  BillingDoc.BillingDocumentType <> 'F8'
