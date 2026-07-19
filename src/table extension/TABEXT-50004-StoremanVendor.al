tableextension 50004 StoremanVendor extends Vendor
{
    fields
    {
        field(50008; "Vendor Type"; Enum "Storeman Vendor Type")
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if Rec."Vendor Type" = Rec."Vendor Type"::SDFR then
                    Rec.Validate("Vendor Posting Group", 'SDFR')
                else
                    if Rec."Vendor Type" = Rec."Vendor Type"::SDWH then
                        Rec.Validate("Vendor Posting Group", 'SDWH');
            end;
        }
        field(50009; "Bank Name Temp"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Bank Address Temp"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50011; "Bank Account No Temp"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Bank Branch Temp"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "SWIFT Code Temp"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "TDS Section Temp"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50015; base64Attachment; Blob)
        {
            Caption = 'Attachment';
            Subtype = Memo;
        }

        field(50016; fileName; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    trigger OnInsert()
    var
        VendorBankAccount_rec: Record "Vendor Bank Account";
        AllowedSections_rec: Record "Allowed Sections";
        AllowedSectionsCheck: Record "Allowed Sections";
        AllowSec_Bol: Boolean;
        BankCode: Code[20];
    begin
        // Access Code is mandatory
        TestField("Assessee Code");

        BankCode := 'BANK' + ' ' + Rec."No.";
        BankCode := CopyStr(BankCode, 1, MaxStrLen(VendorBankAccount_rec.Code));

        //  Create Bank Account
        if not VendorBankAccount_rec.Get(Rec."No.", BankCode) then begin
            VendorBankAccount_rec.Init();
            VendorBankAccount_rec."Vendor No." := Rec."No.";
            VendorBankAccount_rec.Code := BankCode;
            //  Insert values coming from API
            VendorBankAccount_rec.Name := Rec."Bank Name Temp";
            VendorBankAccount_rec.Address := Rec."Bank Address Temp";
            VendorBankAccount_rec."Bank Account No." := Rec."Bank Account No Temp";
            VendorBankAccount_rec."Bank Branch No." := Rec."Bank Branch Temp";
            VendorBankAccount_rec."SWIFT Code" := Rec."SWIFT Code Temp";
            VendorBankAccount_rec.Insert();
        end;
        Rec.Validate("Preferred Bank Account Code", BankCode);


        //  TDS SECTION VALIDATION
        if Rec."TDS Section Temp" <> '' then begin

            //  Validate TDS exists
            AllowedSectionsCheck.Reset();
            AllowedSectionsCheck.SetRange("TDS Section", Rec."TDS Section Temp");

            if not AllowedSectionsCheck.FindFirst() then begin
                Message('TDS Section %1 does not exist in Allowed Sections.', Rec."TDS Section Temp");
                AllowSec_Bol := true;
            end;


            //  INSERT  UPDATE VENDOR TDS
            if not AllowSec_Bol then begin
                AllowedSections_rec.Reset();
                AllowedSections_rec.SetRange("Vendor No", Rec."No.");

                if AllowedSections_rec.FindFirst() then begin
                    //  Update existing
                    AllowedSections_rec."TDS Section" := Rec."TDS Section Temp";
                    AllowedSections_rec.Modify();
                end else begin
                    //  Insert new
                    AllowedSections_rec.Init();
                    AllowedSections_rec."Vendor No" := Rec."No.";
                    AllowedSections_rec."TDS Section" := Rec."TDS Section Temp";
                    AllowedSections_rec.Insert();
                end;
            end;
        end;
    end;


    trigger OnAfterInsert()
    begin
        ProcessAttachment();
    end;

    trigger OnAfterModify()
    begin
        ProcessAttachment();
    end;

    local procedure ProcessAttachment()
    begin
        Rec.CalcFields(base64Attachment);

        if Rec.base64Attachment.HasValue() then
            SaveAttachment();
    end;

    local procedure SaveAttachment()
    var
        AttachmentEntries: Record "Attachments Entries";
        AttachmentEntriesLast: Record "Attachments Entries";
        AzureAttachmentsLoc: Record "Azure Attachments";

        TempBlob: Codeunit "Temp Blob";
        BlobInStr: InStream;
        TempInStr: InStream;
        OutStr: OutStream;

        AzureBlobStorageConnection: Codeunit "Azure Blob Storage Connection";
        FileManagement: Codeunit "File Management";

        FileName: Text;
        FileNameOnly: Text;
        FileExt: Text;

        NewAttachmentID: Integer;
        CurAttachSize: Integer;
    begin
        Rec.CalcFields(base64Attachment);

        if not Rec.base64Attachment.HasValue() then
            exit;

        // ============================================
        // COPY BLOB
        // ============================================
        TempBlob.CreateOutStream(OutStr);
        Rec.base64Attachment.CreateInStream(BlobInStr);
        CopyStream(OutStr, BlobInStr);

        // ============================================
        //  FILE NAME + EXTENSION
        // ============================================
        FileName := Rec.fileName;

        if FileName <> '' then begin
            FileNameOnly := FileManagement.GetFileNameWithoutExtension(FileName);
            FileExt := FileManagement.GetExtension(FileName);
        end else begin
            FileExt := DetectFileTypeFromStream(TempBlob);

            FileNameOnly :=
                'Attachment_' +
                Format(CurrentDateTime, 0, '<Year4><Month,2><Day,2><Hours24><Minutes><Seconds>');

            FileName := FileNameOnly + '.' + FileExt;
        end;

        if FileExt = '' then
            FileExt := 'bin';

        // ============================================
        //  FILE SIZE
        // ============================================
        TempBlob.CreateInStream(TempInStr);
        CurAttachSize := TempInStr.Length;

        if CurAttachSize = 0 then
            Error('Invalid file.');

        // ============================================
        //  GENERATE ID
        // ============================================
        if AttachmentEntriesLast.FindLast() then
            NewAttachmentID := AttachmentEntriesLast."Attachment ID" + 1
        else
            NewAttachmentID := 1;

        // ============================================
        //  AZURE RECORD
        // ============================================
        AzureAttachmentsLoc.Init();
        AzureAttachmentsLoc.Validate("Attachment ID", NewAttachmentID);
        AzureAttachmentsLoc.Validate("File Name", FileNameOnly);
        AzureAttachmentsLoc.Validate("File Extension", FileExt);
        AzureAttachmentsLoc.Validate("Doc Type", AzureAttachmentsLoc."Doc Type"::Vendor);
        AzureAttachmentsLoc.Validate("Table ID", DATABASE::Vendor);
        AzureAttachmentsLoc.Validate("Doc No.", Rec."No.");
        AzureAttachmentsLoc.Validate("Attachment Size", CurAttachSize);
        AzureAttachmentsLoc.Insert(true);

        // ============================================
        //  UPLOAD
        // ============================================
        TempBlob.CreateInStream(TempInStr);

        if not AzureBlobStorageConnection.PutFileIntoAzureContainer(
            Format(NewAttachmentID) + '-' + FileName,
            TempInStr)
        then
            Error('Upload failed.');

        // ============================================
        //  ATTACHMENT ENTRY
        // ============================================
        AttachmentEntries.Init();
        AttachmentEntries.Validate("Table ID", DATABASE::Vendor);
        AttachmentEntries.Validate("Doc Type", AttachmentEntries."Doc Type"::Vendor);
        AttachmentEntries.Validate("Doc No.", Rec."No.");
        AttachmentEntries.Validate("Attachment ID", NewAttachmentID);
        AttachmentEntries.Validate("File Name", FileNameOnly);
        AttachmentEntries.Validate("File Extension", FileExt);
        AttachmentEntries.Validate("Attach Uploaded", true);
        AttachmentEntries.Insert(true);

        //  FIX: File Uploaded From
        AttachmentEntries."File Uploaded From" := AttachmentEntries."Doc Type"::Vendor;
        AttachmentEntries.Modify();

        // ============================================
        //  CLEANUP
        // ============================================
        Clear(Rec.base64Attachment);
        Rec.Modify();
    end;

    // ============================================
    //  AUTO FILE TYPE DETECTION (BINARY)
    // ============================================

    local procedure DetectFileTypeFromStream(var TempBlob: Codeunit "Temp Blob"): Text
    var
        InStr: InStream;
        Buffer: array[20] of Byte;
        i: Integer;
    begin
        TempBlob.CreateInStream(InStr);

        for i := 1 to 20 do
            if not InStr.EOS then
                InStr.Read(Buffer[i]);

        // =====================================
        // PDF
        // =====================================
        if (Buffer[1] = 37) and (Buffer[2] = 80) and (Buffer[3] = 68) then
            exit('pdf');

        // =====================================
        // JPG
        // =====================================
        if (Buffer[1] = 255) and (Buffer[2] = 216) then
            exit('jpg');

        // =====================================
        // PNG
        // =====================================
        if (Buffer[1] = 137) and (Buffer[2] = 80) then
            exit('png');

        // =====================================
        // OLD EXCEL (.xls) → D0 CF 11 E0
        // =====================================
        if (Buffer[1] = 208) and (Buffer[2] = 207) and
           (Buffer[3] = 17) and (Buffer[4] = 224) then
            exit('xls');

        // =====================================
        // ZIP BASED FILES (xlsx/docx/pptx)
        // =====================================
        if (Buffer[1] = 80) and (Buffer[2] = 75) then begin
           
            exit('xlsx');
        end;

        exit('bin');
    end;
}