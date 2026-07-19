query 50000 "Cust Ledger Summary API"
{
    QueryType = API;
    APIPublisher = 'custledgerapi';
    APIGroup = 'custLedgerSummaryAPI';
    APIVersion = 'v2.0';
    EntityName = 'customerLedgerSummary';
    EntitySetName = 'customerLedgerSummaries';

    elements
    {
        dataitem(CustLedgEntry; "Cust. Ledger Entry")
        {
            column(customerNo; "Customer No.") { }

            column(totalRemainingAmtLCY; "Remaining Amt. (LCY)")
            {
                Method = Sum;
            }
        }
    }
}