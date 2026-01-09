use RSVRRawBatch
select   
CustomerIdentificationFileNumberCIF,
TransAccountOpenedDate,
ExtractDate,
TransAccountNumber,
CreditCardInstalment,
TransCurrentCreditTurnover,
TransCreditTurnover1MonthAgo,
TransCreditTurnover2MonthsAgo,
TransCreditTurnover3MonthsAgo,
TransCreditTurnover4MonthsAgo,
TransCreditTurnover5MonthsAgo,
TransCurrency,
UplCurrentBalance,
CreditCardCurrentBalance,
TransCurrentDaysInExcessWithNoLimit,
OdCurrentLimit,
TransDishonoursInTheLast3Months,
TransDishonoursInTheLast6Months,
TransCumulativeDaysInExcessL6M,
TransExpectedCreditTurnover,
SummaryOfInstallments,
PerformanceIndicator,
TransExpectedCreditTurnoverInTheLast12Months
 
 
FROM RSVRRawbatch.DecisionEngine.DecisionEngineUgandaBehScore where extractdate = '2025-10-31'