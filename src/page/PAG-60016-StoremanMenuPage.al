page 60016 " Storeman Menu Page"
{
    Caption = 'Storeman';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group("Storeman App")
            {
                Caption = 'Storeman Master App';
                group(Storeman)
                {
                    ShowCaption = false;
                    grid(StoremanGrid)
                    {
                        GridLayout = Columns;
                        group(Storeman1)
                        {
                            Caption = 'Storeman Master App';
                            grid(StoremanGrid1)
                            {
                                GridLayout = Columns;
                                group(Storeman2)
                                {
                                    ShowCaption = false;
                                    field(StoremanLocation; StoremanLocation)
                                    {
                                        ShowCaption = false;
                                        Editable = false;
                                        trigger OnDrillDown()
                                        begin
                                            Page.Run(Page::"Storeman Location");
                                        end;
                                    }
                                    field(StoremanCustomer; StoremanCustomer)
                                    {
                                        ShowCaption = false;
                                        Editable = false;
                                        trigger OnDrillDown()
                                        begin
                                            Page.Run(Page::"Storeman Customer");
                                        end;
                                    }
                                    field(StoremanVendor; StoremanVendor)
                                    {
                                        ShowCaption = false;
                                        Editable = false;
                                        trigger OnDrillDown()
                                        begin
                                            Page.Run(Page::"Storeman Vendor");
                                        end;
                                    }
                                    field(StoremanItem; StoremanItem)
                                    {
                                        ShowCaption = false;
                                        Editable = false;
                                        trigger OnDrillDown()
                                        begin
                                            Page.Run(Page::"Storeman Item");
                                        end;
                                    }
                                }
                            }
                        }
                        group(InvoiceProcess)
                        {
                            Caption = 'Storeman Invoice App';
                            grid(StormanGridIn1)
                            {
                                GridLayout = Columns;
                                group("StoremanInv")
                                {
                                    ShowCaption = false;
                                    field(StoremanSalesInvoiceProcess; StoremanSalesInvoiceProcess)
                                    {
                                        ShowCaption = false;
                                        Editable = false;
                                        trigger OnDrillDown()
                                        begin
                                            // Page.Run(Page::"Storeman Sales Invoice");
                                        end;
                                    }
                                    field(StoremanSalesCreditMemoProcess; StoremanSalesCreditMemoProcess)
                                    {
                                        ShowCaption = false;
                                        Editable = false;
                                        trigger OnDrillDown()
                                        begin
                                            // PAGE.RunModal(PAGE::"General Ledger Entries", GLEntry);
                                        end;
                                    }
                                    field(StoremanPurchaseProcess; StoremanPurchaseProcess)
                                    {
                                        ShowCaption = false;
                                        Editable = false;
                                        trigger OnDrillDown()
                                        begin

                                        end;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    var
        StoremanLocation: Label 'Storeman Location';
        StoremanCustomer: Label 'Storeman Customer';
        StoremanVendor: Label 'Storeman Vendor';
        StoremanItem: Label 'Storeman Item';
        StoremanInvoices: Label 'Storeman Invoices';
        StoremanSalesInvoiceProcess: Label 'Sales Invoice Process';
        StoremanSalesCreditMemoProcess: Label 'Sales Credit Memo Process';
        StoremanPurchaseProcess: Label 'Purchase Process';

}