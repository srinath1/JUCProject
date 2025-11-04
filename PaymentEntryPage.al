page 50107 "PaymentPageNew"
{
    PageType = Card;
    SourceTable = "PaymentEntry";
    Caption = 'Payment Status';
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'Entry No.';
                    Editable = false;
                }
                field(PaytStatus; Rec.PaytStatus)  // Fixed: Use Rec instead of Paystatus1
                {
                    ApplicationArea = All;
                    Caption = 'Payment Method';
                }
                field(MemberType; Rec.MemberType)
                {
                    ApplicationArea = All;
                    Caption = 'Member Type';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Status';
                }
            }
        }
    }

    // Removed unnecessary variables
    actions
    {
        area(Navigation)
        {
            action(ViewActiveStatus)
            {
                ApplicationArea = All;
                Caption = 'View Active Status';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ActiveStatus: Record "Customer_Status";
                begin
                    // Navigate to related ActiveStatus record
                    if ActiveStatus.Get(Rec."No.") then
                        Page.Run(Page::"PaymentListPage", ActiveStatus)
                    else
                        Message('No Active Status found for Entry No. %1', Rec."No.");
                end;
            }

            action(ViewCombinedData)
            {
                ApplicationArea = All;
                Caption = 'View Combined Data';
                Image = ViewDetails;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    // Navigate to the combined list page
                    Page.Run(Page::"PaymentWithActiveStatus");
                end;
            }
        }
    }

}