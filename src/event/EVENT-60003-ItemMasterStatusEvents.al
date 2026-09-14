namespace NCML.MasterDataIntegration;

using Microsoft.Inventory.Item;

codeunit 60003 "Item Master Status Events"
{
    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterItemInsert(var Rec: Record Item; RunTrigger: Boolean)
    var
        MasterDataStatusAPI: Codeunit "Master Data Status API";
    begin
        if Rec.IsTemporary then
            exit;

        if not RunTrigger then
            exit;

        if Rec."No." = '' then
            exit;

        MasterDataStatusAPI.SendItemStatus(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterItemModify(
        var Rec: Record Item;
        var xRec: Record Item;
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

        MasterDataStatusAPI.SendItemStatus(Rec);
    end;
}




// namespace NCML.MasterDataIntegration;

// using Microsoft.Inventory.Item;

// codeunit 60003 "Item Master Status Events"
// {
//     [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterInsertEvent', '', false, false)]
//     local procedure OnAfterItemInsert(var Rec: Record Item; RunTrigger: Boolean)
//     var
//         MasterDataStatusAPI: Codeunit "Master Data Status API";
//     begin
//         MasterDataStatusAPI.SendItemStatus(Rec);
//     end;


//     [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterModifyEvent', '', false, false)]
//     local procedure OnAfterItemModify(var Rec: Record Item; var xRec: Record Item; RunTrigger: Boolean)
//     var
//         MasterDataStatusAPI: Codeunit "Master Data Status API";
//     begin
//         if Rec.Status <> xRec.Status then
//             MasterDataStatusAPI.SendItemStatus(Rec);
//     end;
// }