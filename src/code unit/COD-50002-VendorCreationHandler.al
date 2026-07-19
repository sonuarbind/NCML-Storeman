codeunit 50002 "Vendor Creation Handler"
{
    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnBeforeInsertEvent', '', true, true)]
    local procedure HandleVendorInsert(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        NoSeriesMgt: Codeunit "No. Series";
        NoSerTab: Record "No. Series";
        SecondVendor: Record Vendor;
        NormalSeries: Code[20];
        SecondSeries: Code[20];
        NewVendorNo: Code[20];
    begin
        if Rec."No." <> '' then
            exit;

        // Vendor Type must be selected
        if Rec."Vendor Type" = Rec."Vendor Type"::" " then
            Error('Vendor Type must be filled.');

        case Rec."Vendor Type" of

            // CONDITION 1 : NORMAL VENDOR
            Rec."Vendor Type"::Normal:
                begin
                    NoSerTab.Reset();
                    NoSerTab.SetRange("Vendor Type", Rec."Vendor Type");

                    if not NoSerTab.FindFirst() then
                        Error('No. Series not defined for Vendor Type %1', Rec."Vendor Type");

                    NormalSeries := NoSerTab.Code;

                    Rec."No." := NoSeriesMgt.GetNextNo(NormalSeries, WorkDate(), true);
                end;


            Rec."Vendor Type"::SDWH:
                begin
                    // 1️ Create Normal Vendor
                    NoSerTab.Reset();
                    NoSerTab.SetRange("Vendor Type", Rec."Vendor Type"::Normal);

                    if not NoSerTab.FindFirst() then
                        Error('Normal Vendor No. Series not defined');

                    NormalSeries := NoSerTab.Code;

                    Rec."No." := NoSeriesMgt.GetNextNo(NormalSeries, WorkDate(), true);

                    // 2️ Create SDWH Vendor with same number
                    SecondVendor.Init();
                    SecondVendor.TransferFields(Rec);

                    // Replace prefix
                    NewVendorNo := 'SDWH_' + Rec."No.";

                    SecondVendor."No." := NewVendorNo;

                    SecondVendor.Insert(false);
                end;

            // CONDITION 3 : SDFR VENDOR
            Rec."Vendor Type"::SDFR:
                begin
                    NoSerTab.Reset();
                    NoSerTab.SetRange("Vendor Type", Rec."Vendor Type"::Normal);


                    if not NoSerTab.FindFirst() then
                        Error('Normal Vendor No. Series not defined');

                    NormalSeries := NoSerTab.Code;

                    Rec."No." := NoSeriesMgt.GetNextNo(NormalSeries, WorkDate(), true);

                    // 2️ Create SDFR Vendor with same number
                    SecondVendor.Init();
                    SecondVendor.TransferFields(Rec);

                    // Replace prefix
                    NewVendorNo := 'SDFR_' + Rec."No.";

                    SecondVendor."No." := NewVendorNo;

                    SecondVendor.Insert(false);
                end;
        end;
    end;
}
