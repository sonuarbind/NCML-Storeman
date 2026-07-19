codeunit 50003 "Item Creation Handler"
{
    [EventSubscriber(ObjectType::Table, Database::Item, 'OnBeforeInsertEvent', '', true, true)]
    local procedure HandleItemInsert(var Rec: Record Item; RunTrigger: Boolean)
    var
        NoSeriesCU: Codeunit "No. Series";
        NoSeries_rec: Record "No. Series";
        NoSeriesCode: Code[20];
    begin

        if Rec."No." <> '' then
            exit;

        if Rec."Item Type" = Rec."Item Type"::" " then
            Error('Item Type must be filled.');


        case Rec."Item Type" of

            Rec."Item Type"::CHE:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;

                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::CUL:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::Dunnage:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::EQP:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::"Fixed Assets":
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::GPW:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::MIS:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::NIV:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::"Other than Commodity":
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::REF:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::Revenue:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::"SCM Commodity":
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::Service:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::Services:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;

            Rec."Item Type"::Spillage:
                begin
                    NoSeries_rec.Reset();
                    Clear(NoSeriesCode);
                    NoSeries_rec.SetRange("Item Type", Rec."Item Type");

                    if not NoSeries_rec.FindFirst() then
                        Error('No. Series not defined for Item Type %1', Rec."Item Type");

                    NoSeriesCode := NoSeries_rec.Code;
                    Rec."No." := NoSeriesCU.GetNextNo(NoSeriesCode, WorkDate(), true);
                end;
        end;
    end;
}
