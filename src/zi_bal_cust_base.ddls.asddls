@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BAL_CUST_BASE
  as select from ZI_ACCT_JOURNAL_DIST_N
{
  key CompanyCode,
  key Customer
}
group by CompanyCode, Customer
