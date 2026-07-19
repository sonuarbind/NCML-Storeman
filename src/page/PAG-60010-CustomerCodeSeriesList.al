page 60010 "Customer Code Series List"
{
    PageType = List;
    Caption = 'Customer Code Series List';
    SourceTable = "Customer Code Series";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Prefix Code"; Rec."Prefix Code")
                {
                    ToolTip = 'Specifies the value of the Prefix Code field.', Comment = '%';
                }
                field("Customer Sagement"; Rec."Customer Sagement")
                {
                    ToolTip = 'Specifies the value of the Customer Sagement field.', Comment = '%';
                }
                field("Last used Code"; Rec."Last used Code")
                {
                    ToolTip = 'Specifies the value of the Last used Code field.', Comment = '%';
                }
            }
        }

    }
}

