tableextension 50005 StoremanItem extends Item
{
    fields
    {
        field(500001; "Item Type"; Enum "Storeman Item Type")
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