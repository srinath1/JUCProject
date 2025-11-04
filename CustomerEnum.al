page 50104 "Customer_Status_List"
{
    PageType = List;
    SourceTable = "Customer_Status";
    Caption = 'Customer Status List';
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                    ToolTip = 'Specifies the customer number';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Status';
                    ToolTip = 'Shows if customer is Active or Inactive';
                }
                field(AllowCreditLimit; Rec.AllowCreditLimit)
                {
                    ApplicationArea = All;
                    Caption = 'Credit Limit';
                    ToolTip = 'Shows the allowed credit limit for the customer';
                    BlankZero = true;
                }
                field(StatusNew; Rec.StatusNew)
                {
                    ApplicationArea = All;
                    Caption = 'New Status';
                    ToolTip = 'Shows the new status field';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Refresh)
            {
                ApplicationArea = All;
                Caption = 'Refresh';
                Image = Refresh;
                ToolTip = 'Refresh the list';

                trigger OnAction()
                begin
                    CurrPage.Update();
                end;
            }
        }
    }
}