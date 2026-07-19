pageextension 50007 BusinessManagerRoleCenter extends "Business Manager Role Center"
{
    actions
    {
        addafter(Action41)
        {
            group(Action64)
            {
                Caption = 'Storeman App Integration';
                Image = FiledPosted;

                action(StoremanMaster)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Storeman App Integration';
                    RunObject = Page " Storeman Menu Page";
                }
            }
        }
    }
}