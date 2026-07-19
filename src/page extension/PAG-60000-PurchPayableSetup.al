pageextension 60000 PurchPayablesSetup extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Posted SC Comp. Rcpt. Nos.")
        {
            field("Prefix Code"; Rec."Prefix Code")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}