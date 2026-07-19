page 60020 BC_APIs
{
    ApplicationArea = All;
    Caption = 'BC_APIs';
    PageType = List;
    SourceTable = "Web Service Aggregate";
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Editable = false;
                field("Object Type"; Rec."Object Type")
                {
                    ToolTip = 'Specifies the ID of the object.';
                }
                field("Object ID"; Rec."Object ID")
                {
                    ToolTip = 'Specifies the ID of the object.';
                }
                field("Service Name"; Rec."Service Name")
                {
                    ToolTip = 'Specifies the name of the service.';
                }
                field(Published; Rec.Published)
                {
                    ToolTip = 'Specifies that the web service is published. A published web service is available on the Business Central Server computer that you were connected to when you published. The web service is available across all Business Central Server instances running on the server computer.';
                }
                field(ODataV4Url; WebServiceManagement.GetWebServiceUrl(Rec, ClientType::ODataV4))
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'OData V4 URL';
                    Editable = false;
                    ExtendedDatatype = URL;
                    ToolTip = 'Specifies the URL that is generated for the web service. You can test the web service immediately by choosing the link in the field.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Show_Page")
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Show Page';
                ApplicationArea = All;
                trigger OnAction()
                var
                begin
                    if (Rec."Object Type" = Rec."Object Type"::Page) Then begin
                        Page.Run(Rec."Object ID");
                    end;
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("Object Type", Rec."Object Type"::Page);
        // Rec.SetFilter("Object ID", '>=%1', 50000);
        if Rec.FindSet() then;
        Rec.FilterGroup(0);
    end;

    var
        WebServiceManagement: Codeunit "Web Service Management";
        ClientType: Enum "Client Type";

    procedure Reload()
    begin
        WebServiceManagement.LoadRecords(Rec);
    end;
}
