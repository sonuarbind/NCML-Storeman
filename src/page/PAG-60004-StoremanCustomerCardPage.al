page 60004 "Storeman Customer Card Page"
{
    ApplicationArea = All;
    Caption = 'Storeman Customer Card Page';
    PageType = Document;
    SourceTable = Customer;
    // UsageCategory = Lists;
    RefreshOnActivate = true;
    Editable = true;
    DeleteAllowed = true;
    InsertAllowed = true;
    ModifyAllowed = true;


    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the customer. The field is either filled automatically from a defined number series, or you enter the number manually because you have enabled manual number entry in the number-series setup.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the name of the customer.';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.', Comment = '%';
                }
                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.', Comment = '%';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.', Comment = '%';
                }
                field("Post Code"; Rec."Post Code")
                {
                    ToolTip = 'Specifies the value of the Post Code field.', Comment = '%';
                }
                field("State Code"; Rec."State Code")
                {
                    ToolTip = 'Specifies the customer''s state code. This state code will appear on all sales documents for the customer.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ToolTip = 'Specifies the value of the Country/Region Code field.', Comment = '%';
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ToolTip = 'Specifies the value of the Phone No. field.', Comment = '%';
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ToolTip = 'Specifies the value of the Email field.', Comment = '%';
                }
                field("Credit Limit (LCY)"; Rec."Credit Limit (LCY)")
                {
                    ToolTip = 'Specifies the value of the Credit Limit (LCY) field.', Comment = '%';
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ToolTip = 'Specifies the value of the Payment Terms Code field.', Comment = '%';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the value of the Salesperson Code field.', Comment = '%';
                }
                field("GST Customer Type"; Rec."GST Customer Type")
                {
                    ToolTip = 'Specifies the type of GST registration for the customer. For example, Registered/Un-registered/Export/Deemed Export etc..';
                }
                field("GST Registration No."; Rec."GST Registration No.")
                {
                    ToolTip = 'Specifies the customer''s goods and service tax registration number issued by authorized body.';
                }
                field("P.A.N. No."; Rec."P.A.N. No.")
                {
                    ToolTip = 'Specifies the Permanent Account No. of Party';
                }
                field("T.A.N. No."; Rec."T.A.N. No.")
                {
                    ToolTip = 'Specifies the value of the T.A.N. No. field.', Comment = '%';
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the value of the Gen. Bus. Posting Group field.', Comment = '%';
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                    ToolTip = 'Specifies the value of the Customer Posting Group field.', Comment = '%';
                }
                field("Customer Sagement"; Rec."Customer Sagement")
                {
                    ToolTip = 'Specifies the value of the Customer Segment field.', Comment = '%';
                }
                field("Customer Type"; Rec."Customer Type")
                {
                    ToolTip = 'Specifies the value of the Customer Type field.', Comment = '%';
                }
                field("Customer Department"; Rec."Customer Department")
                {
                    ToolTip = 'Specifies the value of the Customer Department field.', Comment = '%';
                }
                field("MSME Registraion No."; Rec."MSME Registraion No.")
                {
                    ToolTip = 'Specifies the value of the MSME Registraion No. field.', Comment = '%';
                }
                field("MSME Reg. Applicable"; Rec."MSME Reg. Applicable")
                {
                    ToolTip = 'Specifies the value of the MSME Reg. Applicable field.', Comment = '%';
                }
                // field("Base64 Attachment"; Rec."Base64 Attachment")
                // {
                //     ApplicationArea = All;
                // }


            }
        }
        // area(FactBoxes)
        // {
        //     part("Storeman Attached Documents"; "Storeman Document Attachment")
        //     {
        //         ApplicationArea = All;

        //         SubPageLink = "Table ID" = const(Database::Customer), "Doc Type" = filter(31), "Doc No." = field("No.");

        //     }
        // }


        area(FactBoxes)
        {
            part("Storeman Attached Documents"; "Storeman Document Attachment")
            {
                ApplicationArea = All;

                SubPageLink = "Table ID" = const(Database::Customer), "Doc Type" = const("Azure Doc Type"::Customer), "Doc No." = field("No.");
            }
        }
    }

}
