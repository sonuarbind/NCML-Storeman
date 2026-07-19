pageextension 50005 "Web Services Ext." extends "Web Services"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        addafter(DownloadODataMetadataDocument)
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
                    WebServiceAggregate_Loc: Record "Web Service Aggregate";
                begin
                    CurrPage.GetRecord(WebServiceAggregate_Loc);
                    if (WebServiceAggregate_Loc."Object Type" = WebServiceAggregate_Loc."Object Type"::Page) Then begin
                        Page.Run(WebServiceAggregate_Loc."Object ID");
                    end;
                end;
            }
        }
    }
    // trigger OnOpenPage()
    // var
    //     UserSetup_Rec: Record "User Setup";
    // begin
    //     UserSetup_Rec.Get(UserId);
    //     if not UserSetup_Rec."BC APIs Access" then
    //         Error('You do not have permission to access this page.');
    // end;
}