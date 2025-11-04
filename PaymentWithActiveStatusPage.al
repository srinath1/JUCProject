page 50109 "PaymentWithActiveStatus"
{
    PageType = List;
    SourceTable = "PaymentEntry";
    Caption = 'Payment Status with Active Status';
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
                field(PaytStatus; Rec.PaytStatus)
                {
                    ApplicationArea = All;
                    Caption = 'Payment Method';
                }
                field(MemberType; Rec.MemberType)
                {
                    ApplicationArea = All;
                    Caption = 'Member Type';
                }
                // Display related data from ActiveStatus table
                field(ActiveStatus; GetActiveStatus(Rec."No."))
                {
                    ApplicationArea = All;
                    Caption = 'Active Status';
                    Editable = false;
                }
                field(CreditLimit; GetCreditLimit(Rec."No."))
                {
                    ApplicationArea = All;
                    Caption = 'Credit Limit';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowRelatedActiveStatus)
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
                    // Filter and show related ActiveStatus records
                    ActiveStatus.SetRange("No.", Rec."No.");
                    Page.Run(Page::"PaymentListPage", ActiveStatus);
                end;
            }
        }
    }

    local procedure GetActiveStatus(PaymentNo: Integer): Text[20]
    var
        ActiveStatus: Record "Customer_Status";
    begin
        if ActiveStatus.Get(PaymentNo) then
            exit(Format(ActiveStatus.Status))
        else
            exit('Not Found');
    end;

    local procedure GetCreditLimit(PaymentNo: Integer): Decimal
    var
        ActiveStatus: Record "Customer_Status";
    begin
        if ActiveStatus.Get(PaymentNo) then
            exit(ActiveStatus.AllowCreditLimit)
        else
            exit(0);
    end;
}