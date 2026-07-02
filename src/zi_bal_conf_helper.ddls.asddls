@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Helper for balance conf'
define view entity ZI_BAL_CONF_HELPER
  as select from ztb_bal_conf
{
  key companycode,
  key customer,
  // We grab the last entry using a subquery or standard select if it's 1:1
  m_ind,
  send_mail,
  base64
}
