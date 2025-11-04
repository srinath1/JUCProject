page 50126 "TestPaymentCardPage"
{
    Caption = 'Simple Member List';
    PageType = Card;
    SourceTable = "TestPaymentStatus";
    UsageCategory = Lists;
    ApplicationArea = All;
    //CardPageId = "Simple Member Card";
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(PayStatus; Rec.PayStatus)
                {
                    ApplicationArea = All;
                }
                field(MemberType; Rec.MemberType)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}