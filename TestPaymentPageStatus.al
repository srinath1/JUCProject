page 50125 "TestPaymentListPage"
{
    Caption = 'Simple Member List';
    PageType = List;
    SourceTable = "TestPaymentStatus";
    UsageCategory = Lists;
    ApplicationArea = All;
    CardPageId = 50126;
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