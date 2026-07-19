page 60019 "App Integration Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "App Integration Setup";
    Caption = 'App Integration Setup';
    DeleteAllowed = false;
    Permissions = TableData "G/L Entry" = DMRI;
    layout
    {
        area(Content)
        {
            group("Storeman App")
            {
                grid("Sales Process App")
                {
                    GridLayout = Columns;
                    Caption = 'Sales Invoice App';

                    group("Sales Invoice Setup")
                    {
                        field("Store Update Status API Enable"; Rec."Store Update Status API Enable")
                        {
                            ApplicationArea = All;
                        }
                        field("Storeman Update Status API"; Rec."Storeman Update Status API")
                        {
                            ApplicationArea = All;
                        }
                        field("Storeman St. API Token URL"; Rec."Storeman St. API Token URL")
                        {
                            ApplicationArea = all;
                        }

                        field("Storeman St. API Client ID"; Rec."Storeman St. API Client ID")
                        {
                            ApplicationArea = all;
                        }
                        field("Storeman St. API Secret"; Rec."Storeman St. API Secret")
                        {
                            ApplicationArea = all;
                        }

                    }
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            // action("TesT")
            // {
            //     Caption = 'Delete Salary Staging Data';
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     ApplicationArea = All;
            //     AccessByPermission = TableData "G/L Entry" = DMRI;
            //     Visible = ActionVisible;
            //     trigger OnAction()
            //     var
            //         Payregister: Record PayRegisted_Consolidated;
            //         PayRegisterCons: Record "Pay Register";
            //         PayregStag: Record "Pay Register Staging";
            //         GenJnl: Record "Gen. Journal Line";
            //         SalaryDump: Record SalaryDump;
            //         DimensionValue_Rec: Record "Dimension Value";
            //         GLEntry_rec: Record "G/L Entry";
            //         Cust: Record Customer;
            //         AllowedSection_Rec: Record "Allowed Sections";
            //         CEEPStaging: Record "CEEP Revenue Staging";
            //         CSPExpense_Rec: Record "CSP Expense";
            //         MiriStag: Record "Miri App Staging";
            //         SCMSalesStag: Record "SCM Sales Staging";
            //         SCMConsolidatedEntries_Rec: Record "SCM Sales Consolidated Entry";
            //     begin

            //         Payregister.DeleteAll();
            //         PayRegisterCons.DeleteAll();
            //         PayregStag.DeleteAll();
            //         SalaryDump.DeleteAll();
            //         GenJnl.Reset();
            //         GenJnl.SetRange("Journal Template Name", 'EMPPAYROLL');
            //         GenJnl.SetRange("Journal Batch Name", 'DEFAULT');
            //         if GenJnl.FindSet() then
            //             GenJnl.DeleteAll();
            //     end;
            // }
        }
    }



    var
        ActionVisible: Boolean;

    // trigger OnOpenPage()
    // var
    //     UserSetup_Rec: Record "User Setup";
    // begin
    //     if GuiAllowed then begin
    //         UserSetup_Rec.Get(UserId);
    //         if not UserSetup_Rec."Drishtee APP Setup Access" then
    //             Error('You do not have permission to access this page.');
    //         if UserSetup_Rec."Show Message" then
    //             ActionVisible := true
    //         else
    //             ActionVisible := false;
    //     end;
    // end;
}
