@AbapCatalog.sqlViewName: 'ZICLRST'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Clearing Status'
@Metadata.ignorePropagatedAnnotations: true
define view ZI_CLRST
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'CLRST')
{
  key domain_name,
  key value_position,
  key language,
      value_low,
      text
}
