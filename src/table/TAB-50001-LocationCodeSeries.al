table 50001 "Location Code Series"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Prefix Code"; Code[20])
        {

        }
        field(2; "State Code"; Code[20])
        {
            TableRelation = State.Code;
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