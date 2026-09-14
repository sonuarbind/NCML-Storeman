namespace NCML.MasterDataIntegration;

using Microsoft.Sales.Customer;

codeunit 60004 "Customer Master Status Events"
{
    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterCustomerInsert(var Rec: Record Customer; RunTrigger: Boolean)
    var
        MasterDataStatusAPI: Codeunit "Master Data Status API";
    begin
        if Rec.IsTemporary then
            exit;

        if not RunTrigger then
            exit;

        if Rec."No." = '' then
            exit;

        MasterDataStatusAPI.SendCustomerStatus(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterCustomerModify(
        var Rec: Record Customer;
        var xRec: Record Customer;
        RunTrigger: Boolean)
    var
        MasterDataStatusAPI: Codeunit "Master Data Status API";
    begin
        if Rec.IsTemporary then
            exit;

        if not RunTrigger then
            exit;

        if Rec.Status = xRec.Status then
            exit;

        MasterDataStatusAPI.SendCustomerStatus(Rec);
    end;
}




// namespace NCML.MasterDataIntegration;

// using Microsoft.Sales.Customer;

// codeunit 60004 "Customer Master Status Events"
// {
//     [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterInsertEvent', '', false, false)]
//     local procedure OnAfterCustomerInsert(var Rec: Record Customer; RunTrigger: Boolean)
//     var
//         MasterDataStatusAPI: Codeunit "Master Data Status API";
//     begin
//         MasterDataStatusAPI.SendCustomerStatus(Rec);
//     end;


//     [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterModifyEvent', '', false, false)]
//     local procedure OnAfterCustomerModify(var Rec: Record Customer; var xRec: Record Customer; RunTrigger: Boolean)
//     var
//         MasterDataStatusAPI: Codeunit "Master Data Status API";
//     begin
//         if Rec.Status <> xRec.Status then
//             MasterDataStatusAPI.SendCustomerStatus(Rec);
//     end;
// }
