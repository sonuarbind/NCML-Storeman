namespace NCML.MasterDataIntegration;

using Microsoft.Purchases.Vendor;

codeunit 60002 "Vendor Master Status Events"
{
    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterVendorInsert(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        MasterDataStatusAPI: Codeunit "Master Data Status API";
    begin
        if Rec.IsTemporary then
            exit;

        if not RunTrigger then
            exit;

        if Rec."No." = '' then
            exit;

        MasterDataStatusAPI.SendVendorStatus(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterVendorModify(
        var Rec: Record Vendor;
        var xRec: Record Vendor;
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

        MasterDataStatusAPI.SendVendorStatus(Rec);
    end;
}




// namespace NCML.MasterDataIntegration;

// using Microsoft.Purchases.Vendor;

// codeunit 60002 "Vendor Master Status Events"
// {
//     [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterInsertEvent', '', false, false)]
//     local procedure OnAfterVendorInsert(var Rec: Record Vendor; RunTrigger: Boolean)
//     var
//         MasterDataStatusAPI: Codeunit "Master Data Status API";
//     begin
//         MasterDataStatusAPI.SendVendorStatus(Rec);
//     end;


//     [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterModifyEvent', '', false, false)]
//     local procedure OnAfterVendorModify(var Rec: Record Vendor; var xRec: Record Vendor; RunTrigger: Boolean)
//     var
//         MasterDataStatusAPI: Codeunit "Master Data Status API";
//     begin
//         if Rec.Status <> xRec.Status then
//             MasterDataStatusAPI.SendVendorStatus(Rec);
//     end;
// }