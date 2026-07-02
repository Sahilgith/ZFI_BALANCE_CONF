@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface for balance conf'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_BALANCE_CONF_LIST
  as select from ZI_ACCT_JOURNAL_DIST_N as a
  
   left outer join ztb_bal_conf as b
    on  a.CompanyCode = b.companycode
    and a.Customer    = b.customer
{
  key a.CompanyCode,
  key a.Customer,
  a.PostingDate,
      b.m_ind,
      b.base64,
      b.send_mail,
      b.postingdateee
}
