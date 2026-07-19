page 60012 "Storeman List of Attachments"
{
    PageType = List;
    SourceTable = "Attachments Entries";
    ApplicationArea = All;
    Editable = true;
    RefreshOnActivate = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Attachments; Rec."File Name")
                {
                    Width = 40;
                    ToolTip = 'Specifies the value of the File Name field.', Comment = '%';
                    Editable = false;
                    InstructionalText = 'Click here to Upload';
                    ApplicationArea = All;
                    trigger OnAssistEdit()
                    begin
                        if Rec."Attachment ID" = 0 then
                            UploadFileStream()
                        else
                            DownloadFileStream();
                    end;
                }

                field("File Extension"; Rec."File Extension")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("File Type"; Rec."File Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("File Uploaded From"; Rec."File Uploaded From")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Attached Date"; Rec."Attached Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    var
        DocNoGlobal: Code[20];
        docTypeGlobal: Enum "Azure Doc Type";
        TableIdGlobal: Integer;

    procedure Getdata(Loc_DocType: Enum "Azure Doc Type"; Loc_TableID: Integer; Loc_Doc: Code[20])
    begin
        docTypeGlobal := Loc_DocType;
        TableIdGlobal := Loc_TableID;
        DocNoGlobal := Loc_Doc;
    end;

    trigger OnOpenPage()
    begin
        if Rec."Doc No." <> '' then begin
            DocNoGlobal := Rec."Doc No.";
            docTypeGlobal := Rec."Doc Type";
            TableIdGlobal := Rec."Table ID";
        end;
    end;

    procedure CheckDeuplicateAttchment(var FileName: Text)
    var
        i: Integer;
        FileName2: Text;
        AttachmentsLoc: Record "Azure Attachments";
        FileManagement: Codeunit "File Management";
    begin
        WHILE i = 0 DO BEGIN
            i := 1;
            FileName2 := PadStr(FileName, StrPos(FileName, '.') - 1);
            AttachmentsLoc.SetRange("Doc Type", docTypeGlobal);
            AttachmentsLoc.SetRange("Table ID", TableIdGlobal);
            AttachmentsLoc.SetRange("Doc No.", DocNoGlobal);
            AttachmentsLoc.SetRange("File Name", FileName2);
            if AttachmentsLoc.FindFirst() then begin
                FileName := FileName2 + StrSubstNo('(%1)', AttachmentsLoc.Count) + '.' + FileManagement.GetExtension(FileName);
                i := 0;
            end;
        END;
    end;

    procedure DownloadFileStream()
    var
        Azure: Codeunit "Azure Blob Storage Connection";
        AzureRec: Record "Azure Attachments";
    begin
        AzureRec.SetRange("Attachment ID", Rec."Attachment ID");
        if AzureRec.FindFirst() then
            Azure.FindFileIntoAzureContainer2(AzureRec);
    end;


    procedure uploadfileStream()
    var
        AzureBlobStorageConnection: Codeunit "Azure Blob Storage Connection";
        AttachmentInStream: InStream;
        FileName: Text;
        FileManagement: Codeunit "File Management";
        AzureAttachmentsLoc, AzureAttachment : Record "Azure Attachments";
        AttachEntries: Record "Attachments Entries";
        TotalAttachSize, CurAttachSize : Integer;
    begin
        Clear(AttachmentInStream);
        if UploadIntoStream('Upload File...', '', '', FileName, AttachmentInStream) then begin
            // Verify the stream is populated immediately after reading the file
            CurAttachSize := AttachmentInStream.Length;
            // Message('Stream length after loading file: %1', CurAttachSize); // Debugging line to check length
            if CurAttachSize = 0 then Error('The uploaded file is empty. Please select a valid file.');
            TotalAttachSize := CurAttachSize;
            AttachEntries.SetRange("Table ID", TableIdGlobal);
            AttachEntries.SetRange("Doc Type", docTypeGlobal);
            AttachEntries.SetRange("Doc No.", DocNoGlobal);
            if AttachEntries.FindSet() then
                repeat
                    if AzureAttachmentsLoc.Get(AttachEntries."Attachment ID") then TotalAttachSize += AzureAttachmentsLoc."Attachment Size";
                until AttachEntries.Next() = 0;
            // Check for size limit
            if TotalAttachSize > 10 * 1024 * 1024 then Error('Failed! Size limit of max. 10 MB attachments for Doc. %1 has exceeded. Please delete any to add more attachments or choose a smaller file.', DocNoGlobal);
            CheckDeuplicateAttchment(FileName);
            Clear(AzureAttachmentsLoc);
            AzureAttachmentsLoc.Init();
            AzureAttachmentsLoc.Validate("File Name", FileManagement.GetFileNameWithoutExtension(FileName));
            AzureAttachmentsLoc.Validate("File Extension", FileManagement.GetExtension(FileName));
            AzureAttachmentsLoc.Validate("Doc Type", docTypeGlobal);
            AzureAttachmentsLoc.Validate("Table ID", TableIdGlobal);
            AzureAttachmentsLoc.Validate("Doc No.", DocNoGlobal);
            AzureAttachmentsLoc."Attachment Size" := CurAttachSize;
            AzureAttachmentsLoc.Insert(true);
            // Directly pass the stream to Azure Blob Storage
            if AzureBlobStorageConnection.PutFileIntoAzureContainer(Format(AzureAttachmentsLoc."Attachment ID") + '-' + FileName, AttachmentInStream) then begin
                Rec.Init();
                Rec.Validate("Table ID", TableIdGlobal);
                Rec.Validate("Doc Type", docTypeGlobal);
                Rec.Validate("Doc No.", DocNoGlobal);
                Rec.Validate("Attachment ID", AzureAttachmentsLoc."Attachment ID");
                Rec.Validate("File Name", FileManagement.GetFileNameWithoutExtension(FileName));
                Rec.Validate("File Extension", FileManagement.GetExtension(FileName));
                Rec.Validate("Attach Uploaded", true);
                Rec.Insert(true);
                Message('File uploaded successfully');
                if AzureAttachment.Get(Rec."Attachment ID") then Rec."File Uploaded From" := AzureAttachment."Doc Type";
            end
            else
                Error('Error uploading file to Azure Blob Storage.');
        end;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.Update(true);

        Commit();

        exit(true);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."File Name" := 'Attach File(s)...';
        Rec."File Uploaded From" := Rec."File Uploaded From"::" ";
    end;

}