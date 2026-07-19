table 50003 "App Integration Setup"
{
    Caption = 'App Integration Setup';
    DrillDownPageID = "App Integration Setup";
    LookupPageID = "App Integration Setup";
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Store Update Status API Enable"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Storeman Update Status API"; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Storeman St. API Token URL"; Text[100])
        {
        }
        field(5; "Storeman St. API Client ID"; Text[100])
        {
        }
        field(6; "Storeman St. API Secret"; Text[100])
        {
        }
        field(7; StoremanSales_API; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Storeman Sales Api';
        }
        field(8; XMLPortAPI_Key; Text[1024])
        {
            DataClassification = ToBeClassified;
            Caption = 'XML Port API Key';
        }

    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }


}