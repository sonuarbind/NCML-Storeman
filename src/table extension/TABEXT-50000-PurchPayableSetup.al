tableextension 50000 PurchPayablesSetup extends "Purchases & Payables Setup"
{
    fields
    {
        field(50001; "Prefix Code"; Code[2])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}