page 60006 "Location Code Series List"
{
    PageType = List;
    Caption = 'Location Code Series List';
    SourceTable = "Location Code Series";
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
                field("State Code"; Rec."State Code")
                {
                    ToolTip = 'Specifies the value of the State Code field.', Comment = '%';
                }
                field("Last used Code"; Rec."Last used Code")
                {
                    ToolTip = 'Specifies the value of the Last used Code field.', Comment = '%';
                }
            }
        }

    }

    actions
    {
        area(Processing)
        {
            action(CreateLocation)
            {
                Caption = 'Create Location';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                // CU: Codeunit LocationCombination;
                // NewLocation: Record Location;
                // CU1: Codeunit LocationCombination;
                // TempLocation: Record Location temporary;
                begin

                    // Rec.TestField("State Code");

                    // TempLocation."State Code" := Rec."State Code";
                    // Rec."Preview Location No." := CU.LocationNoSeries(TempLocation);
                    // Rec.Modify();


                    // if Rec."State Code" = '' then
                    //     Error('Please preview State Code first.');

                    // NewLocation.Init();
                    // NewLocation.Code := Rec."Preview Location No.";
                    // NewLocation."State Code" := Rec."State Code";

                    // // Assign the final code
                    // NewLocation.Code := CU.LocationNoSeries(NewLocation);
                    // NewLocation.Insert(true);

                    // Page.Run(Page::"Storeman Location Card", NewLocation);
                    // CurrPage.Close();
                end;
            }
        }
    }

    // trigger OnAfterGetCurrRecord()
    // begin
    //     if Rec."Preview Location No." <> '' then
    //         CurrPage.Caption := Rec."Preview Location No."
    //     else
    //         CurrPage.Caption := 'Create Location';
    // end;
}

