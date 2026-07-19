tableextension 50002 NoserSegmentWise extends "No. Series"
{
    fields
    {
        field(500001; "Segment Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Customer Segment';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }

        field(500002; "Vendor Type"; Enum "Storeman Vendor Type")
        {
            DataClassification = ToBeClassified;
            Caption = 'Vendor Type';
        }
        field(500003; "Item Type"; Enum "Storeman Item Type")
        {
            DataClassification = ToBeClassified;
        }
    }
}