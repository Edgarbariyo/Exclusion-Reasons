select  distinct 
a.FORACID,
a.CIF_ID,
a.ACCT_NAME,
a.SCHM_CODE,
a.SCHM_TYPE,
b.OPERATION_AC 
from vw_TBAADM_GENERAL_ACCT_MAST_TABLE a
left join vw_CUSTOM_CUST_LOANBOOK_RPT b on b.FORACID=a.FORACID
where a.CIF_ID is not null