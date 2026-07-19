codeunit 50001 "Customer Creation Handler"
{
    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnBeforeInsertEvent', '', true, true)]
    local procedure HandleCustomerInsert(var Rec: Record Customer; RunTrigger: Boolean)
    var
        SegmentSeries: Record "Customer Code Series";
        NoSeriesMgt: Codeunit "No. Series";
        NoSerTab: Record "No. Series";
        NoSeriesCode: Code[20];
    begin

        if Rec."No." <> '' then
            exit;

        if Rec."Customer Sagement" = '' then
            Error('Customer Sagement must be filled.');

        NoSerTab.Reset();
        NoSerTab.SetRange("Segment Code", Rec."Customer Sagement");
        if NoSerTab.FindFirst() then
            NoSeriesCode := NoSerTab.Code;

        Rec."No." := NoSeriesMgt.GetNextNo(NoSeriesCode, WorkDate(), true);
    end;


}
