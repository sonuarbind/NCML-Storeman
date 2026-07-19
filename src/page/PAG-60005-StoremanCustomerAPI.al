page 60005 "Storeman Customer API"
{
    ApplicationArea = All;
    Caption = 'storemanCustomerAPI';
    DelayedInsert = true;
    SourceTable = Customer;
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
                    Caption = 'E-Mail';
                }
                field(creditLimitLCY; Rec."Credit Limit (LCY)")
                {
                    Caption = 'Credit Limit (LCY)';
                }
                field(paymentTermsCode; Rec."Payment Terms Code")
                {
                    Caption = 'Payment Terms Code';
                }
                field(salespersonCode; Rec."Salesperson Code")
                {
                    Caption = 'Salesperson Code';
                }
                field(gSTCustomerType; Rec."GST Customer Type")
                {
                    Caption = 'GST Customer Type';
                }
                field(gSTRegistrationNo; Rec."GST Registration No.")
                {
                    Caption = 'GST Registration No.';
                }
                field(pANNo; Rec."P.A.N. No.")
                {
                    Caption = 'P.A.N. No.';
                }
                field(tANNo; Rec."T.A.N. No.")
                {
                    Caption = 'T.A.N. No.';
                }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    Caption = 'Gen. Bus. Posting Group';
                }
                field(customerPostingGroup; Rec."Customer Posting Group")
                {
                    Caption = 'Customer Posting Group';
                }
                field(customerSagement; Rec."Customer Sagement")
                {
                    Caption = 'Customer Sagement';
                }
                field(customerType; Rec."Customer Type")
                {
                    Caption = 'Customer Type';
                }
                field(customerDepartment; Rec."Customer Department")
                {
                    Caption = 'Customer Department';
                }
                field(mSMERegistraionNo; Rec."MSME Registraion No.")
                {
                    Caption = 'MSME Registraion No.';
                }
                field(mSMERegApplicable; Rec."MSME Reg. Applicable")
                {
                    Caption = 'MSME Reg. Applicable';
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

}


// ====================================

// page 60005 "Storeman Customer API"
// {
//     ApplicationArea = All;
//     Caption = 'storemanCustomerAPI';
//     DelayedInsert = true;
//     SourceTable = Customer;
//     PageType = List;
//     ODataKeyFields = SystemId;
//     ModifyAllowed = true;
//     Editable = true;

//     layout
//     {
//         area(Content)
//         {
//             repeater(General)
//             {
//                 field(systemId; Rec.SystemId)
//                 {
//                     Caption = 'SystemId';
//                 }
//                 field(no; Rec."No.")
//                 {
//                     Caption = 'No.';
//                 }
//                 field(name; Rec.Name)
//                 {
//                     Caption = 'Name';
//                 }
//                 field(address; Rec.Address)
//                 {
//                     Caption = 'Address';
//                 }
//                 field(address2; Rec."Address 2")
//                 {
//                     Caption = 'Address 2';
//                 }
//                 field(city; Rec.City)
//                 {
//                     Caption = 'City';
//                 }
//                 field(postCode; Rec."Post Code")
//                 {
//                     Caption = 'Post Code';
//                 }
//                 field(stateCode; Rec."State Code")
//                 {
//                     Caption = 'State Code';
//                 }
//                 field(countryRegionCode; Rec."Country/Region Code")
//                 {
//                     Caption = 'Country/Region Code';
//                 }
//                 field(phoneNo; Rec."Phone No.")
//                 {
//                     Caption = 'Phone No.';
//                 }
//                 field(eMail; Rec."E-Mail")
//                 {
//                     Caption = 'E-Mail';
//                 }
//                 field(creditLimitLCY; Rec."Credit Limit (LCY)")
//                 {
//                     Caption = 'Credit Limit (LCY)';
//                 }
//                 field(paymentTermsCode; Rec."Payment Terms Code")
//                 {
//                     Caption = 'Payment Terms Code';
//                 }
//                 field(salespersonCode; Rec."Salesperson Code")
//                 {
//                     Caption = 'Salesperson Code';
//                 }
//                 field(gSTCustomerType; Rec."GST Customer Type")
//                 {
//                     Caption = 'GST Customer Type';
//                 }
//                 field(gSTRegistrationNo; Rec."GST Registration No.")
//                 {
//                     Caption = 'GST Registration No.';
//                 }
//                 field(pANNo; Rec."P.A.N. No.")
//                 {
//                     Caption = 'P.A.N. No.';
//                 }
//                 field(tANNo; Rec."T.A.N. No.")
//                 {
//                     Caption = 'T.A.N. No.';
//                 }
//                 field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
//                 {
//                     Caption = 'Gen. Bus. Posting Group';
//                 }
//                 field(customerPostingGroup; Rec."Customer Posting Group")
//                 {
//                     Caption = 'Customer Posting Group';
//                 }
//                 field(customerSagement; Rec."Customer Sagement")
//                 {
//                     Caption = 'Customer Sagement';
//                 }
//                 field(customerType; Rec."Customer Type")
//                 {
//                     Caption = 'Customer Type';
//                 }
//                 field(customerDepartment; Rec."Customer Department")
//                 {
//                     Caption = 'Customer Department';
//                 }
//                 field(mSMERegistraionNo; Rec."MSME Registraion No.")
//                 {
//                     Caption = 'MSME Registraion No.';
//                 }
//                 field(mSMERegApplicable; Rec."MSME Reg. Applicable")
//                 {
//                     Caption = 'MSME Reg. Applicable';
//                 }
//                 field(base64Attachment; Rec.base64Attachment)
//                 {
//                     Caption = 'Base64 Attachment';
//                 }
//             }
//         }
//     }

//     var
//         Base64: Text;

// }