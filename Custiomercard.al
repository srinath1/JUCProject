page 50108 "Customer Status Card"
{
    PageType = Card;
    SourceTable = "Customer_Status";
    Caption = 'Customer Status';
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Customer Status Details';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'Customer No.';
                    ToolTip = 'Specifies the unique number for this customer status record';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Status';
                    ToolTip = 'Specifies whether the customer is Active or Inactive';
                }
                field(AllowCreditLimit; Rec.AllowCreditLimit)
                {
                    ApplicationArea = All;
                    Caption = 'Allowed Credit Limit';
                    ToolTip = 'Specifies the maximum credit limit allowed for this customer';
                }
                field(StatusNewTest; Rec.StatusNew)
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
            action(ActivateCustomer)
            {
                ApplicationArea = All;
                Caption = 'Activate Customer';
                Image = Activate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Set customer status to Active';

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Active;
                    Rec.Modify();
                    Message('Customer status set to Active');
                end;
            }

            action(DeactivateCustomer)
            {
                ApplicationArea = All;
                Caption = 'Deactivate Customer';
                Image = Deactivate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Set customer status to Inactive';

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Inactive;
                    Rec.Modify();
                    Message('Customer status set to Inactive');
                end;
            }
        }
    }

    var
        myInt: Integer;
        phoneNo: Text[20];
        " Phone No.": Text[20];
        "E-mail": Text[50];
}