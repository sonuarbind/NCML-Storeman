page 60022 "Cash Receipt Voucher API"
{
    APIGroup = 'cashReceipt';
    APIPublisher = 'cashReceipts';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'cashReceiptVoucher';
    DelayedInsert = true;
    EntityName = 'cashReceiptVoucher';
    EntitySetName = 'cashReceiptVouchers';
    PageType = API;
    SourceTable = "Gen. Journal Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(documentType; Rec."Document Type")
                {
                    Caption = 'Document Type';
                }
                field(receiptType; Rec."Bal. Account Type")
                {
                    Caption = 'Receipt Type';
                }
                field(accountType; Rec."Account Type")
                {
                    Caption = 'Account Type';
                }
                field(accountNo; Rec."Account No.")
                {
                    Caption = 'Account No.';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(narration; Rec.Description)
                {
                    Caption = 'Narration';
                }
                field(referenceID; Rec."External Document No.")
                {
                    Caption = 'Reference ID';
                }
                field(profitCenter; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Profit Center';
                }
                field(costCenter; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Cost Center';
                }
                field(projectCode; Rec."Project Dime")
                {
                    Caption = 'Project Code';
                }
                field(stateCode; Rec."State Code Dim")
                {
                    Caption = 'State Code';
                }
                field(chequeNo; Rec."Cheque No.")
                {
                    Caption = 'Cheque No.';
                }
                field(chequeDate; Rec."Cheque Date")
                {
                    Caption = 'Cheque Date';
                }
                field(externalDocumentNo_; Rec."External Document No.")
                {
                    Caption = 'External Document No.';
                }
                field(externalDocDate; Rec."External Doc. Date")
                {
                    Caption = 'External Doc. Date';
                }
            }
        }
    }


    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        NoSeriesMgt: Codeunit "No. Series";
        GenJnlLine: Record "Gen. Journal Line";
    begin
        Rec."Journal Template Name" := 'CASHRCPTV';
        Rec."Journal Batch Name" := 'USER-A';

        if Rec."Document No." <> '' then begin
            GenJnlLine.Reset();
            GenJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
            GenJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
            GenJnlLine.SetRange("Document No.", Rec."Document No.");

            if GenJnlLine.FindFirst() then
                Rec."Document No." := NoSeriesMgt.GetNextNo('CASHRCPTV', Today(), true);
        end;

        if Rec."Document No." = '' then
            Rec."Document No." := NoSeriesMgt.GetNextNo('CASHRCPTV', Today(), true);

        if Rec."Line No." = 0 then
            Rec."Line No." := GetNextLineNo();

        exit(true);
    end;


    local procedure GetNextLineNo(): Integer
    var
        GenJnlLine: Record "Gen. Journal Line";
    begin
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", 'CASHRCPTV');
        GenJnlLine.SetRange("Journal Batch Name", 'USER-A');

        if GenJnlLine.FindLast() then
            exit(GenJnlLine."Line No." + 10000)
        else
            exit(10000);
    end;
}
