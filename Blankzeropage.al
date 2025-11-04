page 50121 "Invoice Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists; // ✅ REQUIRED
    SourceTable = "Invoice Line";
    Caption = 'Invoice Page';
    // // CardPageId = "Invoice Card"; // ✅ Optional but recommended
    // CaptionML = ENU = 'NAME', DAN = 'Navn';
    // DeleteAllowed = false;
    // Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;

                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Quantity"; Rec."Quantity")
                {
                    ApplicationArea = All;

                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = All;

                }
                field(myInt; myInt)
                {
                    ApplicationArea = All;

                }
            }
        }
    }

    // ✅ Optional: Add actions for better functionality
    actions
    {
        area(Processing)
        {
            action("Add Line")
            {
                ApplicationArea = All;
                Image = NewLine;
                Caption = 'Add Line';

                trigger OnAction()
                var
                    InvoiceLine: Record "Invoice Line";
                begin
                    // Code to add new line
                end;
            }
            action("Add Action")
            {
                ApplicationArea = All;


                trigger OnAction()

                begin
                    // Code to add new line
                    if myInt > 10 then
                        CurrPage.SaveRecord()
                    else
                        Error('Value must be greater than 10');
                end;
            }
        }
    }
    var
        myInt: Integer;
}