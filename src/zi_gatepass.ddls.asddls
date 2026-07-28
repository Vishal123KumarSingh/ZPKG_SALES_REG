@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gatepass CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_GATEPASS
  as select from zdt_gatehead
{
  key id,
  key cast( gatepassno as  abap.char( 12 ) ) as Gatepass,
      lrrrno,
      lrrrdate,
      trasporterno,
      transportername,
      vehicleno
}
