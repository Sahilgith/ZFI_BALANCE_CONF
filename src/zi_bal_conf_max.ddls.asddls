@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface for max table'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BAL_CONF_MAX 
  as select from ztb_bal_conf
{
  key companycode,
  key customer,
      max( postingdateee ) as postingdateee
}
group by
  companycode,
  customer
