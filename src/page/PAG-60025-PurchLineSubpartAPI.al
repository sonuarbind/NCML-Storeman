page 60025 "Purchase Line Subform API"
{
    APIGroup = 'purchase';
    APIPublisher = 'storeman';
    APIVersion = 'v2.0';

    ApplicationArea = All;
    Caption = 'purchaseLineSubformAPI';

    PageType = API;
    SourceTable = "Purchase Line";

    DelayedInsert = true;

    EntityName = 'purchaseLine';
    EntitySetName = 'purchaseLines';

    ODataKeyFields = SystemId;

    PopulateAllFields = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                }

                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }

                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }

                field(type; Rec."Type")
                {
                    Caption = 'Type';
                }

                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(genbusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    Caption = 'Gen. Bus. Posting Group';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }

                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }

                field(directUnitCost; Rec."Direct Unit Cost")
                {
                    Caption = 'Direct Unit Cost';
                }

                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }

                field(gstGroupCode; Rec."GST Group Code")
                {
                    Caption = 'GST Group Code';
                }

                field(hsnSACCode; Rec."HSN/SAC Code")
                {
                    Caption = 'HSN/SAC Code';
                }

                field(gstCredit; Rec."GST Credit")
                {
                    Caption = 'GST Credit';
                }

                field(chargeGroupCode; Rec."Charge Group Code")
                {
                    Caption = 'Charge Group Code';
                }

                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit Of Measure';
                }

                field(profitCentreCode; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Profit Centre Code';
                }

                field(costCentreCode; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Cost Centre Code';
                }
            }
        }
    }
}
