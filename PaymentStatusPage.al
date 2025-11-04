page 50105 "PaymentListPage"
{
    PageType = List;
    SourceTable = "Customer_Status";
    Caption = 'Customer Profiles';
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                }
                field(Status; Rec.Status)  // Fixed: Correct field name
                {
                    ApplicationArea = All;
                    Caption = 'Status';
                }
                field(AllowCreditLimit; Rec.AllowCreditLimit)  // Fixed: Correct field name
                {
                    ApplicationArea = All;
                    Caption = 'Credit Limit';
                }
                field(StatusNew; Rec.StatusNew)  // Fixed: Correct field name
                {
                    ApplicationArea = All;
                    Caption = 'Credit Limit';
                }
            }
        }
    }
}