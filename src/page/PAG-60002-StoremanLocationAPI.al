page 60002 "Storeman Location API"
{
    ApplicationArea = All;
    Caption = 'storemanLocationAPI';
    SourceTable = Location;
    DelayedInsert = true;
    PageType = List;
    ODataKeyFields = SystemId;
    ModifyAllowed = true;
    Editable = true;
    RefreshOnActivate = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field("code"; Rec."Code")
                {
                    Caption = 'Code';
                    // Editable = false;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(address; Rec.Address)
                {
                    Caption = 'Address';
                }
                field(address2; Rec."Address 2")
                {
                    Caption = 'Address 2';
                }
                field(gstAddress; Rec."GST Address")
                {
                    Caption = 'GST Address';
                }
                field(gstAddress2; Rec."GST Address 2")
                {
                    Caption = 'GST Address 2';
                }
                field(city; Rec.City)
                {
                    Caption = 'City';
                }
                field(postCode; Rec."Post Code")
                {
                    Caption = 'Post Code';
                }
                field(stateCode; Rec."State Code")
                {
                    Caption = 'State Code';
                }
                field(countryRegionCode; Rec."Country/Region Code")
                {
                    Caption = 'Country/Region Code';
                }
                field(gstRegistrationNo; Rec."GST Registration No.")
                {
                    Caption = 'GST Registration No.';
                }
                field(tanNo; Rec."T.A.N. No.")
                {
                    Caption = 'T.A.N. No.';
                }
            }
        }
    }
    trigger OnOpenPage()
    begin

    end;
}