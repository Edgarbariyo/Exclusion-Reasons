USE RSVRRAWBATCH
select a.CustomerIdentificationFileNumberCIF as CIF,
a.transaccountnumber as Acct_No,
MinimumOfferLimit,
MinimumTerm,
UplMinimumInstalment,
OfferInterestRate,
UplTerm,
MaximumOfferLimit,
MaximumTerm,
MaximumofferlimitCashAdvance,
MaximumofferlimitCashAdvancetakenup,
BureauStrategytreatmentTreeResultsLeafNodeName,
UplMaximumInstalment,
MinUPLFinalrepayment,
UplCurrentBalance,
Income1,
Itipercentage,
UplMonthsSinceLastTopUp,
UplLimitAllocationtreatmentTreeResults1LeafNodeName,
case when UPLBorrowerType in ('E','B') and UplCurrentBalance <0 then 1
      when CreditCardBorrowerType in ('E','B')  and CreditCardCurrentBalance < 0 and CreditCardLimit>0 and CreditCardInstalment>0 then 1
      when VAFBorrowerType in ('E','B')  and  VafCurrentBalance <0   then 1
      when HomeLoanBorrowerType in ('E','B') and HomeLoanCurrentBalance < 0  then 1
      when CashAdvanceBorrowerType in ('E','B')  and  OdCurrentLimit> 0   then 1
 else 0 end as Borrower_Def FROM [RSVRRawBatch].[PROACTUG].[PROACTUgandaCustScoreConsumer] a
left join [RSVRRawBatch].[PROACTUG].[PROACTUgandaCustScoreConsumerAdd] b
on b.RSVRBusinessDate = a.RSVRBusinessDate
 
and a.CustomerIdentificationFileNumberCIF =b.CustomerIdentificationFileNumberCIF
left join [PROACTUG].[PROACTUgandaCustScoreConsumerFin] c
 
on c.RSVRBusinessDate = a.RSVRBusinessDate
 
and a.CustomerIdentificationFileNumberCIF =c.CustomerIdentificationFileNumberCIF
where
a.RSVRStatusFlag =1
--and a.transaccountnumber = '9030023959835'