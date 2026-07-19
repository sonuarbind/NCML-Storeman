codeunit 50000 "Location Creation Handler"
{

    [EventSubscriber(ObjectType::Table, Database::Location, 'OnBeforeInsertEvent', '', true, true)]
    local procedure HandleLocationInsert(var Rec: Record Location; RunTrigger: Boolean)

    var
        PurchPayableSetup: Record "Purchases & Payables Setup";
        Prefix: Text[20];
        LocationCodeSetries_Rec: Record "Location Code Series";
        LocationCodeSetries_Rec1: Record "Location Code Series";

    begin

        if Rec."State Code" = '' then
            Error('State Code must be filled.');

        PurchPayableSetup.Get();
        PurchPayableSetup.TestField("Prefix Code");

        Prefix := PurchPayableSetup."Prefix Code" + '-' + Rec."State Code";

        LocationCodeSetries_Rec.Reset();
        LocationCodeSetries_Rec.SetRange("Prefix Code", Prefix);
        if not LocationCodeSetries_Rec.FindFirst() then begin
            LocationCodeSetries_Rec1.Init();
            LocationCodeSetries_Rec1."Prefix Code" := Prefix;
            LocationCodeSetries_Rec1."State Code" := Rec."State Code";
            LocationCodeSetries_Rec1."Last used Code" := Prefix + '001';
            LocationCodeSetries_Rec1.Insert();
            Rec.Code := LocationCodeSetries_Rec1."Last used Code";
        end else begin
            Rec.Code := IncStr(LocationCodeSetries_Rec."Last used Code");
            LocationCodeSetries_Rec."Last used Code" := Rec.Code;
            LocationCodeSetries_Rec.Modify();
        end;
    end;
}
