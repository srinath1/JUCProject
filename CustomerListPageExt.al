pageextension 50102 CustomerListExtNew extends "Customer List"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
        addFirst("&Customer")
        {
            action("Reward Levels")
            {
                Caption = 'My Integer Action';
                ApplicationArea = All;
                Image = Information;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction();
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}