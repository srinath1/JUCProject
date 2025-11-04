page 50124 "CustomerDemo Card"
{
    Caption = 'Customer Demo Card';
    PageType = Card;
    SourceTable = "CustomerDemo";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field(Balance; Rec.Balance) { ApplicationArea = All; }
            }
        }
    }
}