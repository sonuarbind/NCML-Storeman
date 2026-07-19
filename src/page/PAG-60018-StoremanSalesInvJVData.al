page 60018 "Raw JV Data API"
{
    SourceTable = "Raw JV Data";
    Caption = 'SalesInvoiceRawJVData';
    DelayedInsert = true;
    PageType = List;
    ODataKeyFields = SystemId;
    ModifyAllowed = true;
    Editable = true;


    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(SystemId; Rec.SystemId)
                {
                    Caption = 'System Id';
                }
                field(postingDate; Rec.PostingDate)
                {
                    Caption = 'Posting Date';
                }
                field(docType; Rec.DocType)
                {
                    Caption = 'Doc Type';
                }
                field(accNo; Rec.AccNo)
                {
                    Caption = 'AccNo';
                }
                field(amt; Rec.Amt)
                {
                    Caption = 'Amount';
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                }
                field(commodity; Rec.Commodity)
                {
                    Caption = 'Commodity';
                }
                field(extDoc; Rec.ExtDoc)
                {
                    Caption = 'ExtDoc';
                }
                field(extDocDate; Rec.ExtDocDate)
                {
                    Caption = 'ExtDocDate';
                }
                field(profitCentDim; Rec.ProfitCentDim)
                {
                    Caption = 'ProfitCentDim';
                }
                field(costCentDim; Rec.CostCentDim)
                {
                    Caption = 'CostCentDim';
                }
                field(projectDim; Rec.ProjectDim)
                {
                    Caption = 'ProjectDim';
                }
                field(stateDim; Rec.StateDim)
                {
                    Caption = 'StateDim';
                }
                field(location; Rec.Location)
                {
                    Caption = 'Location';
                }
                field(auctionId; Rec."Auction ID")
                {
                    Caption = 'Auction ID';
                }
                field(consignmentId; Rec."Consignment ID")
                {
                    Caption = 'Consignment ID';
                }
                field(narration; Rec.Narration)
                {
                    Caption = 'Narration';
                }
                field(referenceId; Rec."Reference ID")
                {
                    Caption = 'Reference ID';
                }
                field(ehopInvNo; Rec.EHOPINvNo)
                {
                    Caption = 'EHOPINvNo';
                }

                // Response fields
                field(status; Rec.Status)
                {
                    Editable = false;
                }
                field(errorMessage; Rec."Error description")
                {
                    Editable = false;
                }
            }
        }
    }
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        JVProcessor: Codeunit 50117;
    begin
        // Assign system fields
        Rec.CASEID := UserId + Format(CurrentDateTime);
        Rec."Imported Date" := Today;
        Rec."Imported Time" := Time;
        Rec."User ID" := UserId;
        Rec.Status := 0;

        Rec.Insert(true);

        // Process record
        JVProcessor.ProcessBatch(Rec.CASEID);

        exit(false);
    end;
}




