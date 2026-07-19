page 60011 "Storeman Document Attachment"
{
    PageType = CardPart;
    SourceTable = "Attachments Entries";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No. of Attachments"; CountAttachments)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    var
                        PageAtt: Page "Storeman List of Attachments";
                        RecAtt: Record "Attachments Entries";
                    begin
                        RecAtt.SetRange("Table ID", Rec."Table ID");
                        RecAtt.SetRange("Doc Type", Rec."Doc Type");
                        RecAtt.SetRange("Doc No.", Rec."Doc No.");

                        PageAtt.SetTableView(RecAtt);

                        PageAtt.Getdata(Rec."Doc Type", Rec."Table ID", Rec."Doc No.");
                        PageAtt.Run();


                    end;
                }
            }
        }
    }

    var
        CountAttachments: Integer;

    trigger OnAfterGetCurrRecord()
    var
        RecAtt: Record "Attachments Entries";
    begin
        if Rec."Doc No." = '' then begin
            CountAttachments := 0;
            exit;
        end;

        RecAtt.Reset();
        RecAtt.SetRange("Table ID", Rec."Table ID");
        RecAtt.SetRange("Doc Type", Rec."Doc Type");
        RecAtt.SetRange("Doc No.", Rec."Doc No.");

        CountAttachments := RecAtt.Count;

    end;


    // trigger OnDeleteRecord(): Boolean
    // begin
    //     CurrPage.Update();
    // end;
}