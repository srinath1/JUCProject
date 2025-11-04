page 50111 "Customer Card Enhanced"
{
    PageType = Card;
    SourceTable = Customer;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        // currpage refers to the current page instance
                        if Rec."No." <> '' then begin
                            currpage.Caption := 'Customer Card - ' + Rec."No.";
                        
                        end;
                    end;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Credit Limit (LCY)"; Rec."Credit Limit (LCY)")
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = HighCreditLimit;

                    trigger OnValidate()
                    begin
                        // Validate credit limit against business rules
                        if Rec."Credit Limit (LCY)" > 100000 then begin
                            Message('High credit limit requires manager approval.');
                            HighCreditLimit := true;
                        end else begin
                            HighCreditLimit := false;
                        end;
                    end;
                }

                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = HighBalance;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Calculate Total Sales")
            {
                ApplicationArea = All;
                Image = Calculate;

                trigger OnAction()
                begin
                    // Using currpage to interact with page controls
                    Message('Calculating sales for customer: %1', Rec."No.");
                    CalculateCustomerSales();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // Initialize style expressions when record loads
        HighCreditLimit := Rec."Credit Limit (LCY)" > 100000;
        HighBalance := Rec."Balance (LCY)" > 50000;
    end;

    local procedure CalculateCustomerSales()
    var
        Customer: Record Customer;
    begin
        // Business logic using current page data
        if Customer.Get(Rec."No.") then begin
            // Process customer sales data
            Message('Sales calculation completed for %1', Customer.Name);
        end;
    end;

    var
        HighCreditLimit: Boolean;
        HighBalance: Boolean;
}