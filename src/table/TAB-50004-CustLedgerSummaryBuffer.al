table 50004 "Cust Ledger Summary Buffer"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Customer No."; Code[20]) { }
        field(2; "Total Remaining Amt LCY"; Decimal) { }
    }

    keys
    {
        key(PK; "Customer No.")
        {
            Clustered = true;
        }
    }
}


codeunit 60110 "Cust Ledger API Mgt"
{
    procedure GetCustomerSummary(CustNoFilter: Code[20])
    var
        Client: HttpClient;
        Response: HttpResponseMessage;
        JsonText: Text;
        JsonObj: JsonObject;
        JsonArr: JsonArray;
        JsonToken: JsonToken;
        LineObj: JsonObject;
        Buffer: Record "Cust Ledger Summary Buffer";
        Url: Text;
        AccessToken: Text;
    begin
        // 🔹 Step 1: Get Access Token
        AccessToken := GetAccessToken();

        // 🔹 Step 2: API URL
        Url := 'https://api.businesscentral.dynamics.com/v2.0/3bba4148-667c-4242-b9c1-d2a2919fd2ef/UTRIssue/api/custledgerapi/custLedgerSummaryAPI/v2.0/companies(''NCMSL'')/customerLedgerSummaries';

        // 🔹 Optional Filter
        if CustNoFilter <> '' then
            Url += '?$filter=customerNo eq ''' + CustNoFilter + '''';

        // 🔹 Step 3: Add Headers
        Client.DefaultRequestHeaders().Add('Authorization', 'Bearer ' + AccessToken);
        Client.DefaultRequestHeaders().Add('Accept', 'application/json');

        // 🔹 Step 4: Call API
        Client.Get(Url, Response);

        if not Response.IsSuccessStatusCode() then begin
            Response.Content().ReadAs(JsonText);
            Error('API Error: %1', JsonText);
        end;

        Response.Content().ReadAs(JsonText);

        // 🔹 Debug (remove later)
        // Message(JsonText);

        // 🔹 Step 5: Parse JSON
        JsonObj.ReadFrom(JsonText);

        if not JsonObj.Get('value', JsonToken) then
            Error('No value node found in response: %1', JsonText);

        JsonArr := JsonToken.AsArray();

        // 🔹 Step 6: Clear Old Data
        Buffer.DeleteAll();

        // 🔹 Step 7: Insert Data
        foreach JsonToken in JsonArr do begin
            LineObj := JsonToken.AsObject();

            Buffer.Init();

            if LineObj.Get('customerNo', JsonToken) then
                Buffer."Customer No." := JsonToken.AsValue().AsText();

            if LineObj.Get('totalRemainingAmtLCY', JsonToken) then
                Buffer."Total Remaining Amt LCY" := JsonToken.AsValue().AsDecimal();

            Buffer.Insert();
        end;

        COMMIT;
    end;

    procedure GetAccessToken(): Text
    var
        Client: HttpClient;
        Content: HttpContent;
        Response: HttpResponseMessage;
        ResponseText: Text;
        JsonObj: JsonObject;
        JsonToken: JsonToken;
        Body: Text;
        Headers: HttpHeaders;
    begin
        Body :=
          'grant_type=client_credentials' +
          '&client_id=7efe7483-1ff8-464a-8282-0b8b296ba7fa' +
          '&client_secret=fI58Q~11u4YU2wkA7pYQZ2D~dcQc5V9fMFYXGafr' +
          '&scope=https://api.businesscentral.dynamics.com/.default';

        Content.WriteFrom(Body);

        // ✅ FIX HERE
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/x-www-form-urlencoded');

        Client.Post(
            'https://login.microsoftonline.com/YOUR_TENANT_ID/oauth2/v2.0/token',
            Content,
            Response);

        if not Response.IsSuccessStatusCode() then begin
            Response.Content().ReadAs(ResponseText);
            Error('Token Error: %1', ResponseText);
        end;

        Response.Content().ReadAs(ResponseText);

        JsonObj.ReadFrom(ResponseText);

        if not JsonObj.Get('access_token', JsonToken) then
            Error('Access token not found');

        exit(JsonToken.AsValue().AsText());
    end;
}

page 60106 "Cust Ledger Summary Page"
{
    PageType = List;
    SourceTable = "Cust Ledger Summary Buffer";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Customer No."; Rec."Customer No.") { }
                field("Total Remaining Amt LCY"; Rec."Total Remaining Amt LCY") { }
            }
        }
    }
}


pageextension 50008 CustomerExt extends "Customer Card"
{
    actions
    {
        addlast(Processing)
        {
            action("Get Ledger Summary API")
            {
                ApplicationArea = All;

                trigger OnAction()
                var
                    ApiMgt: Codeunit "Cust Ledger API Mgt";
                    PageVar: Page "Cust Ledger Summary Page";
                begin
                    // 🔹 Call API
                    ApiMgt.GetCustomerSummary(Rec."No.");

                    // 🔹 Open Page
                    PageVar.Run();
                end;
            }
        }
    }
}