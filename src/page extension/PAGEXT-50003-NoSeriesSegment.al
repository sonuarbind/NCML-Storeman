pageextension 50003 NoserSegmentWise extends "No. Series"
{
    layout
    {
        addafter(LastNoUsed)
        {
            field("Segment Code"; Rec."Segment Code")
            {
                ApplicationArea = all;
                Visible = VisibleShow;
            }
            field("Vendor Type"; Rec."Vendor Type")
            {
                ApplicationArea = All;
                Visible = VisibleShow;
            }
            field("Item Type"; Rec."Item Type")
            {
                ApplicationArea = All;
                Visible = VisibleShow;
            }
        }
    }

    actions
    {

    }
    var
        VisibleShow: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        if UserSetup."User ID" = '500000' then
            VisibleShow := true
        else
            VisibleShow := false;
    end;

}