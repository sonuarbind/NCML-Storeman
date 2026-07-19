query 50001 "Vendor Ledger Summary API"
{
    QueryType = API;
    APIPublisher = 'vendorledgerapi';
    APIGroup = 'vendLedgerSummaryAPI';
    APIVersion = 'v2.0';
    EntityName = 'vendorLedgerSummary';
    EntitySetName = 'vendorLedgerSummaries';

    elements
    {
        dataitem(Vendor_Ledger_Entry; "Vendor Ledger Entry")
        {
            column(vendorNo; "Vendor No.") { }

            column(totalRemainingAmtLCY; "Remaining Amt. (LCY)")
            {
                Method = Sum;
            }
        }
    }
}