page 60001 "Storeman Location Card"
{
    ApplicationArea = All;
    Caption = 'Storeman Location Card';
    PageType = Document;
    SourceTable = Location;
    // UsageCategory = Lists;
    RefreshOnActivate = true;
    Editable = true;
    DeleteAllowed = true;
    InsertAllowed = true;
    ModifyAllowed = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the Code of the location.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the name or address of the location.';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the location address.';
                }
                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies additional address information.';
                }
                field("GST Address"; Rec."GST Address")
                {
                    ToolTip = 'Specifies the GST Address of the location.';
                }
                field("GST Address 2"; Rec."GST Address 2")
                {
                    ToolTip = 'Specifies the GST Address 2 of the location.';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the city of the location.';
                }
                field("Post Code"; Rec."Post Code")
                {
                    ToolTip = 'Specifies the Post Code of the location.';
                }
                field("State Code"; Rec."State Code")
                {
                    ToolTip = 'Specifies the State Code of Location';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ToolTip = 'Specifies the Country/Region Code of Location';
                }
                field("GST Registration No."; Rec."GST Registration No.")
                {
                    ToolTip = 'Specifies the goods and services tax registration number of the location.';
                }
                field("T.A.N. No."; Rec."T.A.N. No.")
                {
                    ToolTip = 'Specifies the T.A.N. No. of the location.';
                }
            }
        }
    }
}
