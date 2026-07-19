page 60009 "Storeman Vendor API"
{
    ApplicationArea = All;
    Caption = 'storemanVendorAPI';
    DelayedInsert = true;
    SourceTable = Vendor;
    PageType = List;
    ODataKeyFields = SystemId;
    ModifyAllowed = true;
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    Editable = false;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(address; Rec.Address)
                {
                    Caption = 'Address';
                }
                field(address2; Rec."Address 2")
                {
                    Caption = 'Address 2';
                }
                field(city; Rec.City)
                {
                    Caption = 'City';
                }
                field(postCode; Rec."Post Code")
                {
                    Caption = 'Post Code';
                }
                field(stateCode; Rec."State Code")
                {
                    Caption = 'State Code';
                }
                field(countryRegionCode; Rec."Country/Region Code")
                {
                    Caption = 'Country/Region Code';
                }
                field(phoneNo; Rec."Phone No.")
                {
                    Caption = 'Phone No.';
                }
                field(eMail; Rec."E-Mail")
                {
                    Caption = 'Email';
                }
                field(paymentTermsCode; Rec."Payment Terms Code")
                {
                    Caption = 'Payment Terms Code';
                }
                field(purchaserCode; Rec."Purchaser Code")
                {
                    Caption = 'Purchaser Code';
                }
                field(pANNo; Rec."P.A.N. No.")
                {
                    Caption = 'P.A.N. No.';
                }
                field(gstRegistrationNo; Rec."GST Registration No.")
                {
                    Caption = 'GST Registration No.';
                }
                field(aRNNo; Rec."ARN No.")
                {
                    Caption = 'ARN No.';
                }
                field(gstVendorType; Rec."GST Vendor Type")
                {
                    Caption = 'GST Vendor Type';
                }
                field(assesseeCode; Rec."Assessee Code")
                {
                    Caption = 'Assessee Code';
                }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    Caption = 'Gen. Bus. Posting Group';
                }
                field(vendorType; Rec."Vendor Type")
                {
                    Caption = 'Vendor Type';
                }
                field(vendorPostingGroup; Rec."Vendor Posting Group")
                {
                    Caption = 'Vendor Posting Group';
                }
                field(vendorCategory; Rec."Vendor Category")
                {
                    Caption = 'Vendor Category';
                }
                field(msmeRegistrationNo; Rec."MSME Registration No.")
                {
                    Caption = 'MSME Registration No.';
                }
                field(msmeRegApplicable; Rec."MSME Reg. Applicable")
                {
                    Caption = 'MSME Reg. Applicable';
                }
                field(preferredBankAccountCode; Rec."Preferred Bank Account Code")
                {
                    Caption = 'Preferred Bank Account Code';
                }
                field(bankNameTemp; Rec."Bank Name Temp")
                {
                    Caption = 'Bank Name';
                }
                field(bankAddressTemp; Rec."Bank Address Temp")
                {
                    Caption = 'Bank Address';
                }
                field(bankAccountNoTemp; Rec."Bank Account No Temp")
                {
                    Caption = 'Bank Account No.';
                }
                field(bankBranchTemp; Rec."Bank Branch Temp")
                {
                    Caption = 'Bank Branch No.';
                }
                field(sWIFTCodeTemp; Rec."SWIFT Code Temp")
                {
                    Caption = 'IFSC Code';
                }
                field(tDSSectionTemp; Rec."TDS Section Temp")
                {
                    Caption = 'TDS Section Temp';
                }
                field(base64Attachment; Base64)
                {
                    Caption = 'Base64 Attachment';

                    trigger OnValidate()
                    var
                        Base64Convert: Codeunit "Base64 Convert";
                        TempBlob: Codeunit "Temp Blob";
                        OutStr: OutStream;
                        InStr: InStream;
                        CleanBase64: Text;
                        PaddingNeeded: Integer;
                    begin
                        if Base64 = '' then
                            exit;

                        CleanBase64 := Base64;

                        // Remove data URI prefix
                        if StrPos(CleanBase64, ',') > 0 then
                            CleanBase64 := CopyStr(CleanBase64, StrPos(CleanBase64, ',') + 1);

                        // Fix URL encoding
                        CleanBase64 := CleanBase64.Replace('%2F', '/');
                        CleanBase64 := CleanBase64.Replace('%2B', '+');
                        CleanBase64 := CleanBase64.Replace('%3D', '=');

                        // Fix URL-safe Base64
                        CleanBase64 := CleanBase64.Replace('-', '+');
                        CleanBase64 := CleanBase64.Replace('_', '/');

                        // Remove unwanted chars
                        CleanBase64 := CleanBase64.Replace('\\n', '');
                        CleanBase64 := CleanBase64.Replace('\\r', '');
                        CleanBase64 := CleanBase64.Replace('\', '');
                        CleanBase64 := CleanBase64.Replace(' ', '');

                        // Fix padding
                        PaddingNeeded := StrLen(CleanBase64) mod 4;
                        if PaddingNeeded <> 0 then
                            CleanBase64 += CopyStr('====', 1, 4 - PaddingNeeded);

                        // Convert Base64 → Binary
                        TempBlob.CreateOutStream(OutStr);
                        Base64Convert.FromBase64(CleanBase64, OutStr);

                        // Save into BLOB
                        TempBlob.CreateInStream(InStr);
                        Rec.base64Attachment.CreateOutStream(OutStr);
                        CopyStream(OutStr, InStr);
                    end;
                }
            }
        }
    }
    var
        Base64: Text;
        fds: Record 7312;
}
