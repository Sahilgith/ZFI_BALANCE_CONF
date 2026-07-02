@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Distinct Accounting Journal Dates'
define view entity ZI_ACCT_JOURNAL_DIST_N
  as select from I_AccountingDocumentJournal( P_Language: $session.system_language )
{
   key CompanyCode,
   key Customer,
  max( PostingDate ) as PostingDate
   
}
where Ledger = '0L'
  and FinancialAccountType = 'D'
group by 
  CompanyCode,
 Customer

