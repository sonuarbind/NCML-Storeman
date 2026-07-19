page 60007 "Storeman Vendor"
{
    ApplicationArea = All;
    Caption = 'Storeman Vendor';
    PageType = List;
    SourceTable = Vendor;
    CardPageId = "Storeman Vendor Card";
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the vendor. The field is either filled automatically from a defined number series, or you enter the number manually because you have enabled manual number entry in the number-series setup.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the vendor''s name. You can enter a maximum of 30 characters, both numbers and letters.';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the vendor''s address.';
                }
                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies additional address information.';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the vendor''s city.';
                }
                field("Post Code"; Rec."Post Code")
                {
                    ToolTip = 'Specifies the postal code.';
                }
                field("State Code"; Rec."State Code")
                {
                    ToolTip = 'Specifies the State Code of Vendor';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ToolTip = 'Specifies the vendor''s telephone number.';
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ToolTip = 'Specifies the vendor''s email address.';
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies which purchaser is assigned to the vendor.';
                }
                field("GST Vendor Type"; Rec."GST Vendor Type")
                {
                    ToolTip = 'Specifies the type of GST registration or the vendor. For example, Registered/Un-registered/Import/Composite/Exempted/SEZ.';
                }
                field("GST Registration No."; Rec."GST Registration No.")
                {
                    ToolTip = 'Specifies the vendors GST registration number issued by authorized body.';
                }
                field("P.A.N. No."; Rec."P.A.N. No.")
                {
                    ToolTip = 'Specifies the Permanent Account No. of Party';
                }
                field("ARN No."; Rec."ARN No.")
                {
                    ToolTip = 'Specifies the ARN number of the consignee till GST registration number is not assigned to the consignee.';
                }
                field("Assessee Code"; Rec."Assessee Code")
                {
                    ToolTip = 'Specifies the Assessee Code by whom any tax or sum of money is payable';
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the vendor''s trade type to link transactions made for this vendor with the appropriate general ledger account according to the general posting setup.';
                }
                field("Vendor Posting Group"; Rec."Vendor Posting Group")
                {
                    ToolTip = 'Specifies the vendor''s market type to link business transactions made for the vendor with the appropriate account in the general ledger.';
                }
                field("Vendor Category"; Rec."Vendor Category")
                {
                    ToolTip = 'Specifies the value of the Vendor Category field.', Comment = '%';
                }
                field("MSME Registration No."; Rec."MSME Registration No.")
                {
                    ToolTip = 'Specifies the value of the MSME Registration No. field.', Comment = '%';
                }
                field("MSME Reg. Applicable"; Rec."MSME Reg. Applicable")
                {
                    ToolTip = 'Specifies the value of the MSME Reg. Applicable field.', Comment = '%';
                }
                field("Preferred Bank Account Code"; Rec."Preferred Bank Account Code")
                {
                    ToolTip = 'Specifies the vendor bank account that will be used by default on payment journal lines for export to a payment bank file.';
                }
            }
        }
        area(FactBoxes)
        {
            part("Storeman Attached Documents"; "Storeman Document Attachment")
            {
                ApplicationArea = All;

                SubPageLink = "Table ID" = const(Database::Vendor), "Doc Type" = const("Azure Doc Type"::Vendor), "Doc No." = field("No.");
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Show document")
            {
                Promoted = true;
                PromotedCategory = Process;
                Image = ShowList;

                trigger OnAction()
                var
                    StoremanVendorCard: page "Storeman Vendor Card";
                    Vendor_rec: Record Vendor;
                begin
                    Vendor_rec.Reset();
                    Vendor_rec.SetRange("No.", Rec."No.");
                    StoremanVendorCard.SetTableView(Vendor_rec);
                    StoremanVendorCard.Run();
                end;
            }

        }
    }
    // trigger OnAfterGetCurrRecord()
    // begin
    //     CurrPage."Storeman Attached Documents".Page.Getdata(
    //         Enum::"Azure Doc Type"::Vendor,
    //         Database::Vendor,
    //         Rec."No."  
    //     );
    // end;
}


