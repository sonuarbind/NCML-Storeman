page 60015 "Storeman Item API"
{
    ApplicationArea = All;
    Caption = 'storemanItemAPI';
    DelayedInsert = true;
    SourceTable = Item;
    PageType = List;
    ODataKeyFields = SystemId;
    ModifyAllowed = true;
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(systemId; Rec.SystemId)
                {
                    Caption = 'System Id';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(type; Rec."Type")
                {
                    Caption = 'Type';
                }
                field(baseUnitofMeasure; Rec."Base Unit of Measure")
                {
                    Caption = 'Base Unit of Measure';
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                }
                field(costingMethod; Rec."Costing Method")
                {
                    Caption = 'Costing Method';
                }
                field(InventoryPostingGroup; Rec."Inventory Posting Group")
                {
                    Caption = 'Inventory Posting Group';
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                }
                field(gSTGroupCode; Rec."GST Group Code")
                {
                    Caption = 'GST Group Code';
                }
                field(hSNSACCode; Rec."HSN/SAC Code")
                {
                    Caption = 'HSN/SAC Code';
                }
                field(gSTCredit; Rec."GST Credit")
                {
                    Caption = 'GST Credit';
                }
                field(itemType; Rec."Item Type")
                {
                    Caption = 'Item Type';
                }
                field(exempted; Rec.Exempted)
                {
                    Caption = 'Exempted';
                }
                field(salesUnitofMeasure; Rec."Sales Unit of Measure")
                {
                    Caption = 'Sales Unit of Measure';
                }
                field(purchUnitofMeasure; Rec."Purch. Unit of Measure")
                {
                    Caption = 'Purch. Unit of Measure';
                }
            }
        }
    }
}
