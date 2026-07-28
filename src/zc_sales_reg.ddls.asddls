@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption ~ Sales Register'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@Search.searchable: true
@ObjectModel.usageType:{
    serviceQuality: #D,
    sizeCategory: #XXL,
    dataClass: #TRANSACTIONAL
}

define root view entity ZC_SALES_REG
  as projection on ZR_SALES_REG
{
              @Search.defaultSearchElement: true
              @EndUserText.label: 'Invoice Number'
  key         BillingDocument,
              @EndUserText.label: 'Invoice Item'
  key         BillingDocumentItem,
              @EndUserText.label: 'Invoice URL'
              BillingDocumentURL,
              @EndUserText.label: 'Invoice Date'
              BillingDocumentDate,
              @Search.defaultSearchElement: true
              @EndUserText.label: 'Billing Document Type'
              BillingDocumentType,
              @EndUserText.label: 'Plant'
              Plant,
              @EndUserText.label: 'Plant desc.'
              PlantName,
              @EndUserText.label: 'Storage Location'
              StorageLocation,
              @EndUserText.label: 'Batch'
              Batch,
              @EndUserText.label: 'Sold-To-Party'
              SoldToParty,
              @EndUserText.label: 'Sold-To-Party Name'
              SoldToPartyName,
              @EndUserText.label: 'Ship-To-Party'
              ShipToParty,
              @EndUserText.label: 'Ship-To-Party Name'
              ShipToPartyName,
              @EndUserText.label: 'Ship-To GSTIN No.'
              ShipToGSTIN,
              @EndUserText.label: 'State Code.'
              ShipToStateCode,
              @EndUserText.label: 'Ship-to Street'
              ShipToStreet,
              @EndUserText.label: 'Ship-to City'
              ShipToCity,
              @EndUserText.label: 'Ship-to Postal Code'
              ShipToPostalCode,
              @EndUserText.label: 'State Code as per GST'
              ShipToStateCodeGST,
              @EndUserText.label: 'Ship-to Country'
              ShipToCountry,
              @EndUserText.label: 'Ship-to PAN'
              ShipToPAN,
              @EndUserText.label: 'Bill-To-Party'
              BillToParty,
              @EndUserText.label: 'Bill-To-Party Name'
              BillToPartyName,
              @EndUserText.label: 'Bill-to Street'
              BillToStreet,
              @EndUserText.label: 'Bill-to City'
              BillToCity,
              @EndUserText.label: 'Bill-to Postal Code'
              BillToPostalCode,
              @EndUserText.label: 'Bill-to Region'
              BillToRegion,
              @EndUserText.label: 'Bill-to Country'
              BillToCountry,
              @EndUserText.label: 'Bill-to GSTIN No.'
              soldToGSTIN,
              @EndUserText.label: 'Bill-to PAN'
              BillToPAN,
              @EndUserText.label: 'Payer'
              PayerParty,
              @EndUserText.label: 'Payer Name'
              PayerName,
              @EndUserText.label: 'Agent UOM'
              agentUOM,
              @EndUserText.label: 'Agent Commission'
              @Semantics.amount.currencyCode: 'agentuom'
              agentcommition,
              @EndUserText.label: 'Pur. Ord. No.'
              PurchaseOrderNo,
              @EndUserText.label: 'SO Doc Type'
              SODocType,
              @EndUserText.label: 'Sales Order No'
              SalesDocument,
              @EndUserText.label: 'Order Item'
              OrderItem,
              @EndUserText.label: 'Order Date'
              OrderDate,
              @EndUserText.label: 'UoM'
              qtyuom,
              @EndUserText.label: 'Order Qty'
              OrderQuantity,
              @EndUserText.label: 'Sales Rate'
              salesRate,
              @EndUserText.label: 'AMT UOM'
              amtuom,
              @EndUserText.label: 'Base Amount(Sales)'
              BaseAmountSales,
              @EndUserText.label: 'Freight Charge(Sales)'
              FreightChargeSales,
              @EndUserText.label: 'Delivery No.'
              DeliveryNo,
              @EndUserText.label: 'Del. Item'
              DeliveryItem,
              @EndUserText.label: 'Del. Date'
              deliverydate,
              @EndUserText.label: 'Material'
              material,
              @EndUserText.label: 'Mat. Grp.'
              ProductGroup,
              @EndUserText.label: 'Material Desc.'
              BillingDocumentItemText,
              @EndUserText.label: 'HSN Code'
              ConsumptionTaxCtrlCode,
              @EndUserText.label: 'Delivery Quantity'
              ActualDeliveryQuantity,
              @EndUserText.label: 'Delivery UOM'
              deluom,
              @EndUserText.label: 'UOM'
              uom,
              @DefaultAggregation: #SUM
              @EndUserText.label: 'Invoiced Qty'
              BillingQuantity,
              @EndUserText.label: 'Invoice Rate'
              invrate,
              @EndUserText.label: 'AMT UOM'
              CURRUOM,
              
              @EndUserText.label: 'Difference Amount'
              @Semantics.amount.currencyCode: 'CURRUOM'
              differenceamt,
              
              @EndUserText.label: 'Base Amount'
              @Semantics.amount.currencyCode: 'CURRUOM'
              NetAmount,
              
              @EndUserText.label: 'AMT UOM'
              SALESUOM,
              @EndUserText.label: 'Discount'
              discount,
              @EndUserText.label: 'CGST Rate'
              CGSTRATE,
              @DefaultAggregation: #SUM
              @EndUserText.label: 'CGST Amt'
              CGSTvalue,
              @EndUserText.label: 'SGST RATE'
              SGSTRATE,
              @DefaultAggregation: #SUM
              @EndUserText.label: 'SGST Amt'
              SGSTvalue,
              
              @EndUserText.label: 'IGST RATE'
              IGSTRATE,
              @DefaultAggregation: #SUM
              @EndUserText.label: 'IGST Amt'
              IGSTvalue,
//              @EndUserText.label: 'Comp Cess Amnt'
//              compcessamt,
              @EndUserText.label: 'TCS Rate'
              tcsrate,
              @DefaultAggregation: #SUM
              @EndUserText.label: 'TCS Value'
              Tcsvalue,
              @EndUserText.label: 'Freight Amount'
              freightamt,
              @EndUserText.label: 'Freight Rate'
              freightrate,

              -- Inspection Rate and Charges
              @EndUserText.label: 'Inspection Rate'
              inspectionrate,
              @DefaultAggregation: #SUM
              @EndUserText.label: 'Inspection Amt'
              @Semantics.amount.currencyCode: 'CURRUOM'
              inspectionamt,

              -- Added Field: Total Taxable Amount (Right after Inspection Amt)
              @DefaultAggregation: #SUM
              @EndUserText.label: 'Total Taxable Amount'
              @Semantics.amount.currencyCode: 'CURRUOM'
              TotalTaxableAmt,
              @DefaultAggregation: #SUM
              @EndUserText.label: 'Total Invoice Amount'
              totalinvamt,
              @EndUserText.label: 'E-Way Bill Number'
              EWayBillNumber,
              @EndUserText.label: 'E-Way Bill Date'
              EwayBillDate,
              @EndUserText.label: 'Accounting Document'
              AccountingDocument,
              @EndUserText.label: 'Accounting Document Date'
              DocumentDate,
              @EndUserText.label: 'Acc Doc Status'
              InvoiceClearingStatus,
              @EndUserText.label: 'Cancelled Invoice'
              BillingDocumentIsCancelled,
              @EndUserText.label: 'Canc. Invoice Itm'
              CancelledBillingDocument,
              @EndUserText.label: 'Order Status'
              OverallSDProcessStatusDesc,
              @EndUserText.label: 'Invoice Status'
              OverallBillingStatusDesc,
              @EndUserText.label: 'Delivery Status'
              DeliveryStatusDescription,
              @EndUserText.label: 'Order Open Quantity'
              openqty,
              @EndUserText.label: 'Place Of Supply'
              PlaceOfSupply,
              @EndUserText.label: 'Agent'
              agent,
              @EndUserText.label: 'Agent Name'
              agentname,
              @EndUserText.label: 'Distribution Channel'
              DistributionChannel,
              @EndUserText.label: 'Division'
              Division,
              @EndUserText.label: 'Gatepass Number'
              GatepassNumber,
              @Search.defaultSearchElement: true
              @EndUserText.label: 'Sales Inquiry'
              salesinq,
              @EndUserText.label: 'Sales Inquiry Item'
              salesinqitem,
              @EndUserText.label: 'Sales Quotation'
              SalesQuotation,
              @EndUserText.label: 'Sales Quotation Item'
              SalesQuotationItem,
              @EndUserText.label: 'Sales Contract'
              SalesContract,
              @EndUserText.label: 'Sales Contract Item'
              SalesContractItem,
              @EndUserText.label: 'Bill Submission Date'
              YY1_BillSubmissionDate_BDH,
              @EndUserText.label: 'Bill to Paying Authority'
              YY1_BilltoPayingAuthor_BDH,
              @EndUserText.label: 'CO6 Date'
              yy1_co6date_bdh,
              @EndUserText.label: 'CO7 Date'
              YY1_CO7Date_BDH,
              @EndUserText.label: 'E-Dispatch Note'
              YY1_EDispatchNote_BDH,
              @EndUserText.label: 'E-Dispatch Note Date'
              YY1_EdispatchNoteDate_BDH,
              @EndUserText.label: 'LD Deduction Currency'
              YY1_LDDeduction_BDHC,
              @EndUserText.label: 'LD Deduction Amount'
              @Semantics.amount.currencyCode: 'YY1_LDDeduction_BDHC'
              YY1_LDDeduction_BDH,
              @EndUserText.label: 'R-Note'
              YY1_RNote_BDH,
              @EndUserText.label: 'R-Note Date'
              YY1_RNoteDate_BDH,
              @EndUserText.label: 'Railway Receiving Date'
              YY1_RailwayReceivingDa_BDH,
              @EndUserText.label: 'SD Deduction Currency'
              YY1_SDDeduduction_BDHC,
              @EndUserText.label: 'SD Deduction Amount'
              @Semantics.amount.currencyCode: 'YY1_SDDeduduction_BDHC'
              YY1_SDDeduduction_BDH,
              @EndUserText.label: 'Warranty Deduction Currency'
              YY1_WarrantyDeductionA_BDHC,
              @EndUserText.label: 'Warranty Deduction Amount'
              @Semantics.amount.currencyCode: 'YY1_WarrantyDeductionA_BDHC'
              YY1_WarrantyDeductionA_BDH,
              @EndUserText.label: 'Warranty ID'
              YY1_WarrantyId_BDH,
              @EndUserText.label: 'Remarks'
              YY1_Remarks_BDH,
              @EndUserText.label: 'Transporter Name'
              YY1_TransporterNameGP_BDH,
              @EndUserText.label: 'Transporter GSTIM'
              YY1_TransporterGSTIN_G_BDH,
              @EndUserText.label: 'LR Number'
              YY1_LRNumber_BDH,
              @EndUserText.label: 'LR Date'
              YY1_LRDate1_BDH,
              @EndUserText.label: 'VehicleNumber'
              YY1_MotorVehicleNo_BDH,
              @EndUserText.label: 'Gate Pass Number '
              YY1_GatepassNo_BDH,
              @EndUserText.label: 'Order Reason '
              SDDocumentReason
}
