codeunit 60050 "Attachment Management"
{
    procedure CreateFromBase64(RecRefVariant: Variant; Base64Text: Text; FileName: Text; FileExt: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        InStr: InStream;
        OutStr: OutStream;
        Base64Convert: Codeunit "Base64 Convert";
        AzureBlob: Codeunit "Azure Blob Storage Connection";

        AzureAttachments: Record "Azure Attachments";
        AttachEntries: Record "Attachments Entries";

        RecRef: RecordRef;
        FieldRef: FieldRef;

        DocNo: Code[20];
        TableId: Integer;
        DocType: Enum "Azure Doc Type";

        FileMgt: Codeunit "File Management";

        AttachSize: Integer;
        TotalSize: Integer;
        FinalFileName: Text;
    begin
        if Base64Text = '' then
            Error('Base64 content is empty.');

        // Convert Variant → RecordRef
        RecRef.GetTable(RecRefVariant);
        TableId := RecRef.Number;

        // Get Document No.
        if RecRef.FieldExist(1) then begin
            FieldRef := RecRef.Field(1);
            DocNo := FieldRef.Value;
        end else
            Error('Document No. not found.');

        // Assign Doc Type (IMPORTANT)
        DocType := DocType::Customer;

        // Convert Base64 → Stream
        TempBlob.CreateOutStream(OutStr);
        Base64Convert.FromBase64(Base64Text, OutStr);
        TempBlob.CreateInStream(InStr);

        // File size
        AttachSize := TempBlob.Length;
        if AttachSize = 0 then
            Error('File is empty.');

        // Calculate total size
        AttachEntries.SetRange("Table ID", TableId);
        AttachEntries.SetRange("Doc No.", DocNo);

        if AttachEntries.FindSet() then
            repeat
                if AzureAttachments.Get(AttachEntries."Attachment ID") then
                    TotalSize += AzureAttachments."Attachment Size";
            until AttachEntries.Next() = 0;

        TotalSize += AttachSize;

        if TotalSize > 10 * 1024 * 1024 then
            Error('Total attachment size exceeds 10 MB.');

        // Handle duplicate file name
        FinalFileName := GetUniqueFileName(FileName, TableId, DocNo, DocType);

        // Insert Azure Attachment record
        AzureAttachments.Init();
        AzureAttachments.Validate("File Name", FileMgt.GetFileNameWithoutExtension(FinalFileName));
        AzureAttachments.Validate("File Extension", FileExt);
        AzureAttachments.Validate("Table ID", TableId);
        AzureAttachments.Validate("Doc No.", DocNo);
        AzureAttachments.Validate("Doc Type", DocType);
        AzureAttachments."Attachment Size" := AttachSize;
        AzureAttachments.Insert(true);

        // Upload to Azure
        if not AzureBlob.PutFileIntoAzureContainer(
            Format(AzureAttachments."Attachment ID") + '-' + FinalFileName,
            InStr)
        then
            Error('Error uploading file to Azure.');

        // Insert Attachment Entry
        AttachEntries.Init();
        AttachEntries.Validate("Table ID", TableId);
        AttachEntries.Validate("Doc No.", DocNo);
        AttachEntries.Validate("Doc Type", DocType);
        AttachEntries.Validate("Attachment ID", AzureAttachments."Attachment ID");
        AttachEntries.Validate("File Name", FileMgt.GetFileNameWithoutExtension(FinalFileName));
        AttachEntries.Validate("File Extension", FileExt);
        AttachEntries.Validate("Attach Uploaded", true);
        AttachEntries.Insert(true);
    end;


    procedure GetUniqueFileName(FileName: Text; TableId: Integer; DocNo: Code[20]; DocType: Enum "Azure Doc Type"): Text
    var
        AzureAttachments: Record "Azure Attachments";
        FileMgt: Codeunit "File Management";
        NameOnly: Text;
        Ext: Text;
        Counter: Integer;
        NewName: Text;
    begin
        NameOnly := FileMgt.GetFileNameWithoutExtension(FileName);
        Ext := FileMgt.GetExtension(FileName);

        NewName := FileName;
        Counter := 1;

        AzureAttachments.SetRange("Table ID", TableId);
        AzureAttachments.SetRange("Doc No.", DocNo);
        AzureAttachments.SetRange("Doc Type", DocType);

        while AzureAttachments.Get(NewName) do begin
            NewName := NameOnly + '(' + Format(Counter) + ').' + Ext;
            Counter += 1;
        end;

        exit(NewName);
    end;




}