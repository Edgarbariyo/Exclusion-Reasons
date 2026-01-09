USE [RSVRRawBatch];

SELECT
    -- from table A
    a.CIF                                                    AS CIF,
    a.TransAccountNumber                                     AS TransAccountNumber,
    a.CashAdvanceLimitAllocationTreatmentTreeResultsLeafnodename
                                                             AS CashAdvanceLimitAllocation_LeafNodeName,
    a.Income1                                                AS Income1,
    a.RSVRBusinessDate                                       AS RSVRBusinessDate,

    -- from table B (give them unique / clear names)
    b.UplLimitAllocationtreatmentTreeResults1LeafNodeName     AS UplLimitAllocation_LeafNodeName,
    b.CustomerIdentificationNumberID                         AS CustomerIdentificationNumberID,
    b.IPPSNumber                                             AS IPPSNumber,
    b.Employer_id                                            AS Employer_id,
    b.sector                                                 AS sector,
    b.TransAccountOpenedDate                                 AS TransAccountOpenedDate,
    b.ECTO                                                   AS ECTO,
    b.BRI                                                    AS BRI,
    b.Employment_Type                                        AS Employment_Type,
    b.Worst_Status_Type                                      AS Worst_Status_Type,
    b.GrossIncome                                            AS GrossIncome
FROM (
    SELECT
        CustomerIdentificationFileNumberCIF AS CIF,
        TransAccountNumber,
        CashAdvanceLimitAllocationTreatmentTreeResultsLeafnodename,
        Income1,
        RSVRBusinessDate
    FROM [RSVRRawBatch].[PROACTUG].[PROACTUgandaCustScoreConsumerMonthlyFin] AS c
) a
LEFT JOIN (
    SELECT
        CustomerIdentificationFileNumberCIF AS CIF,
        UplLimitAllocationtreatmentTreeResults1LeafNodeName,
        CustomerIdentificationNumberID,
        ISNULL(IPPSNumber,'') AS IPPSNumber,
        SpareIntegerField1 AS Employer_id,
        SpareStringField1 AS sector,
        TransAccountOpenedDate,
        ExpectedCreditTurnoverL12mStandardised AS ECTO,
        PerformanceIndicator AS BRI,

        CASE
            WHEN employmenttype = '001' THEN 'Employed Full Time'
            WHEN employmenttype = '002' THEN 'Contractor'
            WHEN employmenttype = '003' THEN 'Private Practice'
            WHEN employmenttype = '004' THEN 'Self-Employed'
            WHEN employmenttype = '005' THEN 'Employed Part Time'
            WHEN employmenttype = '006' THEN 'Unemployed'
            WHEN employmenttype = '007' THEN 'Retired/Pensioner'
            WHEN employmenttype = '008' THEN 'Student'
            WHEN employmenttype = '009' THEN 'Other'
            WHEN employmenttype = '010' THEN 'Not Disclosed'
            WHEN employmenttype = '011' THEN 'Employed Full Time-Bank'
            WHEN employmenttype = '012' THEN 'Employed Part Time-Bank'
            WHEN employmenttype = '013' THEN 'Other - Recurring'
            ELSE ''
        END AS Employment_Type,

        CASE
            WHEN WorstCustomerStatus = 'A' THEN 'Arrears'
            WHEN WorstCustomerStatus = 'B' THEN 'Bad Debt'
            WHEN WorstCustomerStatus = 'C' THEN 'Safe Custody'
            WHEN WorstCustomerStatus = 'D' THEN 'Deceased'
            WHEN WorstCustomerStatus = 'E' THEN 'Revoked'
            WHEN WorstCustomerStatus = 'F' THEN 'Letter of demand'
            WHEN WorstCustomerStatus = 'G' THEN 'Pledged'
            WHEN WorstCustomerStatus = 'H' THEN 'Watchlist'
            WHEN WorstCustomerStatus = 'I' THEN 'Insolvent'
            WHEN WorstCustomerStatus = 'J' THEN 'Judgement Taken'
            WHEN WorstCustomerStatus = 'L' THEN 'Legal'
            WHEN WorstCustomerStatus = 'N' THEN 'Non-resident'
            WHEN WorstCustomerStatus = 'O' THEN 'Over-limit'
            WHEN WorstCustomerStatus = 'P' THEN 'Property in Possession'
            WHEN WorstCustomerStatus = 'Q' THEN 'Lost'
            WHEN WorstCustomerStatus = 'R' THEN 'Refer All Enquiries'
            WHEN WorstCustomerStatus = 'S' THEN 'Stop Debits'
            WHEN WorstCustomerStatus = 'T' THEN 'Stop All Entries'
            WHEN WorstCustomerStatus = 'U' THEN 'Fraud'
            WHEN WorstCustomerStatus = 'W' THEN 'Written-off'
            WHEN WorstCustomerStatus = 'X' THEN 'Lock-up'
            ELSE ''
        END AS Worst_Status_Type,

        GrossIncome,
        RSVRBusinessDate
    FROM [RSVRRawBatch].[PROACTUG].[PROACTUgandaCustScoreConsumerMonthly]
) b
    ON b.RSVRBusinessDate = a.RSVRBusinessDate
   AND b.CIF            = a.CIF
WHERE a.RSVRBusinessDate = '2025-11-30';
