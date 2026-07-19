codeunit 50117 "JV API Processor"
{
    procedure ProcessBatch(CASEID: Text[100])
    var
        RawJV: Record "Raw JV Data";
        ErrorFound: Boolean;
    begin
        ErrorFound := false;

        RawJV.Reset();
        RawJV.SetRange(CASEID, CASEID);

        if RawJV.FindSet() then
            repeat
                if ValidateRecord(RawJV) <> '' then begin
                    RawJV.Status := 1;
                    RawJV.Modify();
                    ErrorFound := true;
                end else begin
                    RawJV.Validated := true;
                    RawJV.Modify();
                end;
            until RawJV.Next() = 0;

        if ErrorFound then
            Error('Validation failed. Check errorMessage field.');

        CreateSalesDocuments(CASEID);
    end;

    // ================= VALIDATION =================
    procedure ValidateRecord(var RawJV: Record "Raw JV Data"): Text
    var
        Customer: Record Customer;
        Item: Record Item;
        Location: Record Location;
        DimValue: Record "Dimension Value";
        Err: Text;
        Amt: Decimal;
        PDate: Date;
    begin
        Clear(Err);

        if RawJV.PostingDate = '' then
            Err += 'Posting Date missing;'
        else begin
            Evaluate(PDate, RawJV.PostingDate);
            if PDate = 0D then
                Err += 'Invalid Posting Date;';
        end;

        if RawJV.Amt = '' then
            Err += 'Amount missing;'
        else begin
            Evaluate(Amt, RawJV.Amt);
            if Amt <= 0 then
                Err += 'Amount must be > 0;';
        end;

        if not Customer.Get(RawJV.AccNo) then
            Err += 'Customer not found;';

        if not Item.Get(RawJV."Item No.") then
            Err += 'Item not found;';

        if not Location.Get(RawJV.Location) then
            Err += 'Invalid Location;';

        if not DimValue.Get('PROFIT CENTRE', RawJV.ProfitCentDim) then
            Err += 'Invalid Profit Centre;';

        if not DimValue.Get('COST CENTRE', RawJV.CostCentDim) then
            Err += 'Invalid Cost Centre;';

        if not DimValue.Get('PROJECTS', RawJV.ProjectDim) then
            Err += 'Invalid Project;';

        if not DimValue.Get('STATE', RawJV.StateDim) then
            Err += 'Invalid State;';

        RawJV."Error description" := Err;
        exit(Err);
    end;

    // ================= CREATE SALES DOCUMENT =================
    procedure CreateSalesDocuments(CASEID: Text[100])
    var
        RawJV: Record "Raw JV Data";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeries: Codeunit "No. Series";
        SalesCommentLine: Record "Sales Comment Line";

        ShtctDime3: Code[20];
        ShtctDim4: Code[20];

        DimSetID: Integer;
        DocNo: Code[20];
        LastEHOP: Code[20];
        LineNo: Integer;
        Amt: Decimal;
        PDate: Date;

        Narr1: Text[80];
        Narr2: Text[80];
        Narr3: Text[80];
        Narr4: Text[50];
    begin
        LastEHOP := '';

        RawJV.Reset();
        RawJV.SetCurrentKey(CASEID, EHOPINvNo);
        RawJV.SetRange(CASEID, CASEID);

        if RawJV.FindSet() then
            repeat

                // ================= HEADER =================
                if LastEHOP <> RawJV.EHOPINvNo then begin
                    SalesSetup.Get();


                    // Document Type
                    if RawJV.DocType = 'Invoice' then begin
                        DocNo := NoSeries.GetNextNo(SalesSetup."Invoice Nos.", WorkDate, true);
                        SalesHeader.Init();
                        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
                    end else begin
                        DocNo := NoSeries.GetNextNo(SalesSetup."Credit Memo Nos.", WorkDate, true);
                        SalesHeader.Init();
                        SalesHeader."Document Type" := SalesHeader."Document Type"::"Credit Memo";
                    end;

                    if RawJV.DocType = 'Credit Memo' then
                        CheckDuplicateExternalDoc(RawJV);

                    Evaluate(PDate, RawJV.PostingDate);

                    SalesHeader."No." := DocNo;
                    SalesHeader.Insert(true);
                    Evaluate(ShtctDime3, RawJV.ProjectDim);
                    Evaluate(ShtctDim4, RawJV.StateDim);
                    SalesHeader.Validate("Sell-to Customer No.", RawJV.AccNo);
                    SalesHeader.Validate("Posting Date", PDate);
                    SalesHeader.Validate("Document Date", PDate);
                    SalesHeader.Validate("Location Code", RawJV.Location);
                    SalesHeader.Validate("External Document No.", RawJV.ExtDoc);

                    SalesHeader."Auction ID" := RawJV."Auction ID";
                    SalesHeader."Consignment ID" := RawJV."Consignment ID";
                    SalesHeader."User Batch Name" := RawJV.CASEID;
                    SalesHeader."Jv Invoice No" := RawJV.EHOPINvNo;
                    SalesHeader.VALIDATE(SalesHeader."Shortcut Dimension 1 Code", RawJV.ProfitCentDim);
                    SalesHeader.VALIDATE(SalesHeader."Shortcut Dimension 2 Code", RawJV.CostCentDim);
                    SalesHeader.ValidateShortcutDimCode(3, ShtctDime3);
                    SalesHeader.ValidateShortcutDimCode(4, ShtctDim4);

                    if RawJV.DocType = 'Credit Memo' then
                        SalesHeader."Applies-to Doc. Type" := SalesHeader."Applies-to Doc. Type"::Invoice;

                    SalesHeader.Modify(true);

                    // ===== NARRATION =====
                    if RawJV.Narration <> '' then begin
                        Narr1 := CopyStr(RawJV.Narration, 1, 80);
                        Narr2 := CopyStr(RawJV.Narration, 81, 80);
                        Narr3 := CopyStr(RawJV.Narration, 161, 80);
                        Narr4 := CopyStr(RawJV.Narration, 241, 50);

                        InsertComment(SalesHeader, DocNo, 10000, Narr1, PDate);
                        InsertComment(SalesHeader, DocNo, 20000, Narr2, PDate);
                        InsertComment(SalesHeader, DocNo, 30000, Narr3, PDate);
                        InsertComment(SalesHeader, DocNo, 40000, Narr4, PDate);
                    end;

                    LineNo := 0;
                end;

                // ================= LINE =================
                LineNo += 10000;
                Evaluate(Amt, RawJV.Amt);

                SalesLine.Init();
                SalesLine."Document Type" := SalesHeader."Document Type";
                SalesLine."Document No." := DocNo;
                SalesLine."Line No." := LineNo;

                SalesLine.Insert(true);

                SalesLine.Validate(Type, SalesLine.Type::Item);
                SalesLine.Validate("No.", RawJV."Item No.");
                SalesLine.Validate("Sell-to Customer No.", RawJV.AccNo);
                SalesLine.Validate("Location Code", RawJV.Location);
                SalesLine.Validate(Commodity, RawJV.Commodity);
                SalesLine.Validate(Quantity, 1);
                SalesLine.Validate("Unit Price", Amt);

                SalesLine.VALIDATE(SalesLine."Shortcut Dimension 1 Code", RawJV.ProfitCentDim);
                SalesLine.VALIDATE(SalesLine."Shortcut Dimension 2 Code", RawJV.CostCentDim);
                Evaluate(ShtctDime3, RawJV.ProjectDim);
                Evaluate(ShtctDim4, RawJV.StateDim);
                SalesLine.ValidateShortcutDimCode(3, ShtctDime3);
                SalesLine.ValidateShortcutDimCode(4, ShtctDim4);
                SalesLine.Modify(true);

                // ================= UPDATE RAW =================
                RawJV.Status := 2;
                RawJV.Modify();

                LastEHOP := RawJV.EHOPINvNo;

            until RawJV.Next() = 0;
    end;


    // ================= COMMENT FUNCTION =================
    local procedure InsertComment(SalesHeader: Record "Sales Header"; DocNo: Code[20]; LineNo: Integer; CommentText: Text[80]; PDate: Date)
    var
        SalesCommentLine: Record "Sales Comment Line";
    begin
        if CommentText = '' then
            exit;

        SalesCommentLine.Init();
        SalesCommentLine."Document Type" := SalesHeader."Document Type";
        SalesCommentLine."No." := DocNo;
        SalesCommentLine."Document Line No." := 0;
        SalesCommentLine."Line No." := LineNo;
        SalesCommentLine.Date := PDate;
        SalesCommentLine.Comment := CommentText;
        SalesCommentLine.Insert(true);
    end;

    local procedure CheckDuplicateExternalDoc(RawJV: Record "Raw JV Data")
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::"Credit Memo");
        SalesHeader.SetRange("Sell-to Customer No.", RawJV.AccNo);
        SalesHeader.SetRange("External Document No.", RawJV.ExtDoc);

        if SalesHeader.FindFirst() then
            Error(
              'External Document No. %1 already exists for Customer %2 in Credit Memo %3',
              RawJV.ExtDoc,
              RawJV.AccNo,
              SalesHeader."No.");
    end;
}
