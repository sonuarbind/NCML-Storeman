table 50002 "Customer Code Series"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Prefix Code"; Code[20])
        {

        }
        field(2; "Customer Sagement"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Customer Segment';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(3; "Last used Code"; Code[20])
        {

        }

    }

    keys
    {
        key(PK; "Prefix Code")
        {
            Clustered = true;
        }
    }
}