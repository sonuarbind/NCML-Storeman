page 60024 "Purchase Invoice Page API"
{
    APIGroup = 'purchase';
    APIPublisher = 'storeman';
    APIVersion = 'v2.0';

    ApplicationArea = All;
    Caption = 'purchaseInvoicePageAPI';

    PageType = API;
    SourceTable = "Purchase Header";

    DelayedInsert = true;

    EntityName = 'purchaseInvoice';
    EntitySetName = 'purchaseInvoices';

    ODataKeyFields = SystemId;

    SourceTableView = where("Document Type" = const(Invoice));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(documentType; Rec."Document Type")
                {
                    Caption = 'Document Type';
                }
                field(vendorNo; Rec."Buy-from Vendor No.")
                {
                    Caption = 'Vendor No.';
                }

                field(vendorInvoiceNo; Rec."Vendor Invoice No.")
                {
                    Caption = 'Vendor Invoice No.';
                }

                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }

                field(invoiceDate; Rec."Document Date")
                {
                    Caption = 'Invoice Date';
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                }

                field(currencyCode; Rec."Currency Code")
                {
                    Caption = 'Currency Code';
                }

                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }

                field(gstVendorType; Rec."GST Vendor Type")
                {
                    Caption = 'GST Vendor Type';
                }

                field(vendorGSTRegNo; Rec."Vendor GST Reg. No.")
                {
                    Caption = 'Vendor GST Reg. No.';
                    Editable = false;
                }

                field(payToVendorNo; Rec."Pay-to Vendor No.")
                {
                    Caption = 'Pay-to Vendor No.';
                }
                field(externalDocumentNo; Rec."Vendor Invoice No.")
                {
                    Caption = 'External Document No.';
                }
                field(purchaserCode; Rec."Purchaser Code")
                {
                    Caption = 'Purchaser Code';
                }

                field(paymentTermsCode; Rec."Payment Terms Code")
                {
                    Caption = 'Payment Terms Code';
                }

                field(profitCentreCode; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Profit Centre Code';
                }

                field(costCentreCode; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Cost Centre Code';
                }
            }

            part(purchaseLines; "Purchase Line Subform API")
            {
                SubPageLink =
                    "Document Type" = field("Document Type"),
                    "Document No." = field("No.");
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Document Type" := Rec."Document Type"::Invoice;
    end;


    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        NoSeries: Codeunit "No. Series";
    begin

        Rec."Document Type" := Rec."Document Type"::Invoice;

        if Rec."No." = '' then
            Rec."No." := NoSeries.GetNextNo('PURINV', Today, true);

        exit(true);
    end;
}
