namespace MyCompany.DimensionAPI;

using Microsoft.Finance.Dimension;

page 60026 "Dimension Value API"
{
    PageType = API;
    SourceTable = "Dimension Value";
    Caption = 'Dimension Value';
    ApplicationArea = All;

    APIPublisher = 'mycompany';
    APIGroup = 'dimension';
    APIVersion = 'v2.0';
    EntityName = 'dimensionValue';
    EntitySetName = 'dimensionValues';

    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            field(id; Rec.SystemId)
            {
                Caption = 'Id';
                Editable = false;
            }
            field(dimensionCode; Rec."Dimension Code")
            {
                Caption = 'Dimension Code';
                Editable = false;
            }
            field(code; Rec.Code)
            {
                Caption = 'Code';
            }
            field(name; Rec.Name)
            {
                Caption = 'Name';
            }
            field(dimensionValueType; Rec."Dimension Value Type")
            {
                Caption = 'Dimension Value Type';
            }
            field(blocked; Rec.Blocked)
            {
                Caption = 'Blocked';
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange("Dimension Code", CostCentreDimensionCodeLbl);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Dimension Code" := CostCentreDimensionCodeLbl;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Dimension Code" := CostCentreDimensionCodeLbl;
        exit(true);
    end;

    var
        CostCentreDimensionCodeLbl: Label 'COST CENTRE', Locked = true;
}