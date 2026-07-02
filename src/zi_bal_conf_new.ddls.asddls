@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface FOR BALANCE CONFIRMATION'
@Metadata.ignorePropagatedAnnotations: true
define root  view entity ZI_BAL_CONF_NEW 
as select from I_Customer as Customer 

left outer join I_CustomerCompany as Company
on Customer.Customer = Company.Customer


left outer join zdb_bal_conf as db
on Customer.Customer = db.customer
and Company.CompanyCode = db.companycode

{
    key Company.CompanyCode as Companycode,
    key Customer.Customer as Customer,
    db.postingdateee,
    db.base64 ,
    db.m_ind ,
    db.send_mail 
} 
