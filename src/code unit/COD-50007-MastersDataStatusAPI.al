namespace NCML.MasterDataIntegration;

using Microsoft.Purchases.Vendor;
using Microsoft.Inventory.Item;
using Microsoft.Sales.Customer;

codeunit 50007 "Master Data Status API"
{
    procedure SendVendorStatus(Vendor: Record Vendor)
    begin
        SendStatus('vendor', Vendor."No.", Format(Vendor.Status));
    end;

    procedure SendItemStatus(Item: Record Item)
    begin
        SendStatus('item', Item."No.", Format(Item.Status));
    end;

    procedure SendCustomerStatus(Customer: Record Customer)
    begin
        SendStatus('client', Customer."No.", Format(Customer.Status));
    end;


    local procedure SendStatus(EntityType: Text; NAVCode: Text; BCStatus: Text)
    var
        Client: HttpClient;
        Content: HttpContent;
        Headers: HttpHeaders;
        Response: HttpResponseMessage;
        RequestBody: Text;
        ResponseText: Text;
    begin
        RequestBody := StrSubstNo('{"entity_type":"%1","nav_code":"%2","bc_status":"%3"}', EntityType, NAVCode, BCStatus);

        Content.WriteFrom(RequestBody);

        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/json');

        if not Client.Post('https://ncml-backend.techqware.com/api/v1/business_central/bc_status_update', Content, Response)
        then begin
            Message('Unable to connect to Master Data Status API.');

            exit;
        end;

        Response.Content.ReadAs(ResponseText);

        if not Response.IsSuccessStatusCode() then begin
            Message('API failed.\Status Code: %1\Status: %2\Payload: %3', Response.HttpStatusCode(), ResponseText, RequestBody);

            exit;
        end;

        Message('API successful.\Response: %1', ResponseText);
    end;
}