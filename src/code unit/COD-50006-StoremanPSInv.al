codeunit 50006 "Storeman Sales Response"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean)
    begin
        if SalesInvHdrNo <> '' then
            SendInvoiceToAPI(SalesInvHdrNo);
    end;

    local procedure SendInvoiceToAPI(PostedInvoiceNo: Code[20])
    var
        SalesInvHeader: Record "Sales Invoice Header";
        GLEntry: Record "G/L Entry";
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        Content: HttpContent;
        Headers: HttpHeaders;
        JsonObject: JsonObject;
        RequestBody: Text;
        ResponseBody: Text;
        DocumentType: Text;
    begin
        // Get Posted Sales Invoice
        if not SalesInvHeader.Get(PostedInvoiceNo) then
            Error('Posted Sales Invoice %1 not found.', PostedInvoiceNo);

        // Get Document Type from G/L Entry
        GLEntry.Reset();
        GLEntry.SetRange("Document No.", PostedInvoiceNo);

        if GLEntry.FindFirst() then
            DocumentType := Format(GLEntry."Document Type")
        else
            Error('G/L Entry not found for Posted Invoice %1.', PostedInvoiceNo);

        // Create JSON Payload
        JsonObject.Add('InvoiceNo', SalesInvHeader."No.");
        JsonObject.Add('InvoiceType', Format(SalesInvHeader."Invoice Type"));
        JsonObject.Add('DocumentType', DocumentType);
        JsonObject.Add('JVInvoiceNo', SalesInvHeader."Jv Invoice No");

        JsonObject.WriteTo(RequestBody);

        // Prepare HTTP Content
        Content.WriteFrom(RequestBody);

        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/json');

        // Prepare HTTP Request
        Request.Method := 'POST';
        Request.SetRequestUri('https://ncml-backend.techqware.com/api/v1/business_central/invoices/details');
        Request.Content := Content;

        // Send Request
        if not Client.Send(Request, Response) then
            Error('Unable to connect to Storeman API.');

        // Read Response
        Response.Content.ReadAs(ResponseBody);

        // Handle Response
        if Response.IsSuccessStatusCode() then
            Message('Invoice %1 sent successfully.\Response: %2', PostedInvoiceNo, ResponseBody)
        else
            Error('API Error.\Status Code: %1\Response: %2', Response.HttpStatusCode(), ResponseBody);
    end;
}




// codeunit 50150 "Storeman Invoice Integration"
// {
//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
//     local procedure OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean)
//     begin
//         // Run only for Posted Sales Invoice
//         if SalesInvHdrNo <> '' then
//             SendInvoiceToAPI(SalesInvHdrNo);
//     end;

//     local procedure SendInvoiceToAPI(PostedInvoiceNo: Code[20])
//     var
//         SalesInvHeader: Record "Sales Invoice Header";
//         Client: HttpClient;
//         Request: HttpRequestMessage;
//         Response: HttpResponseMessage;
//         Content: HttpContent;
//         Headers: HttpHeaders;
//         JsonObject: JsonObject;
//         RequestBody: Text;
//         ResponseBody: Text;
//     begin
//         // Get Posted Sales Invoice
//         if not SalesInvHeader.Get(PostedInvoiceNo) then
//             Error('Posted Sales Invoice %1 not found.', PostedInvoiceNo);

//         // Create JSON
//         JsonObject.Add('InvoiceNo', SalesInvHeader."No.");
//         JsonObject.Add('InvoiceType', Format(SalesInvHeader."Invoice Type"));
//         JsonObject.Add('DocumentType', 'Invoice');

//         JsonObject.WriteTo(RequestBody);

//         // HTTP Content
//         Content.WriteFrom(RequestBody);

//         Content.GetHeaders(Headers);
//         Headers.Clear();
//         Headers.Add('Content-Type', 'application/json');

//         // HTTP Request
//         Request.Method := 'POST';
//         Request.SetRequestUri('https://ncml-backend.techqware.com/api/v1/business_central/invoices/details');
//         Request.Content := Content;

//         // Send API Request
//         if not Client.Send(Request, Response) then
//             Error('Unable to connect to NCML API.');

//         // Read Response
//         Response.Content.ReadAs(ResponseBody);

//         if Response.IsSuccessStatusCode() then
//             Message('Invoice %1 sent successfully.\Response: %2', PostedInvoiceNo, ResponseBody)
//         else
//             Error('API Error.\Status Code: %1\Response: %2', Response.HttpStatusCode(), ResponseBody);
//     end;
// }