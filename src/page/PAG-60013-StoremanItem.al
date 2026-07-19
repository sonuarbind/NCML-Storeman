page 50013 "Storeman Item"
{
    ApplicationArea = All;
    Caption = 'Storeman Item';
    PageType = List;
    SourceTable = Item;
    CardPageId = StoremanItemCardPage;
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies a description of the item.';
                }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies if the item card represents a physical inventory unit (Inventory), a labor time unit (Service), or a physical unit that is not tracked in inventory (Non-Inventory).';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ToolTip = 'Specifies the base unit used to measure the item, such as piece, box, or pallet. The base unit of measure also serves as the conversion basis for alternate units of measure.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the category that the item belongs to. Item categories also contain any assigned item attributes.';
                }
                field("Costing Method"; Rec."Costing Method")
                {
                    ToolTip = 'Specifies the method that is used to calculate the unit cost of the item.';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ToolTip = 'Specifies links between business transactions made for the item and an inventory account in the general ledger, to group amounts for that item type.';
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ToolTip = 'Specifies the item''s product type to link transactions made for this item with the appropriate general ledger account according to the general posting setup.';
                }
                field("GST Group Code"; Rec."GST Group Code")
                {
                    ToolTip = 'Specifies an unique identifier for the GST group code used to calculate and post GST.';
                }
                field("HSN/SAC Code"; Rec."HSN/SAC Code")
                {
                    ToolTip = 'Specifies an unique identifier for the type of HSN or SAC that is used to calculate and post GST.';
                }
                field("GST Credit"; Rec."GST Credit")
                {
                    ToolTip = 'Specifies if the GST credit has to be availed or not.';
                }
                field(Exempted; Rec.Exempted)
                {
                    ToolTip = 'Specifies whether the item is exempted from GST or not.';
                }
                field("Sales Unit of Measure"; Rec."Sales Unit of Measure")
                {
                    ToolTip = 'Specifies the unit of measure code used when you sell the item.';
                }
                field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                {
                    ToolTip = 'Specifies the unit of measure code used when you purchase the item.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Show document")
            {
                Promoted = true;
                PromotedCategory = Process;
                Image = ShowList;

                trigger OnAction()
                var
                    StoremanItemCard: page StoremanItemCardPage;
                    Item_rec: Record Item;
                begin
                    Item_rec.Reset();
                    Item_rec.SetRange("No.", Rec."No.");
                    StoremanItemCard.SetTableView(Item_rec);
                    StoremanItemCard.Run();
                end;
            }

        }
    }

    var
        myInt: Integer;
}