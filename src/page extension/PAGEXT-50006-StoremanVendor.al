pageextension 50006 StoremanVendor extends "Vendor Card"
{
    layout
    {
        addafter("Vendor Posting Group")
        {
            field("Vendor Type"; Rec."Vendor Type")
            {
                ApplicationArea = All;
            }
        }
    }

}