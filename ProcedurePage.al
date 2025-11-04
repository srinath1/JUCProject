page 50123 "CustomerDemo List"
{
    Caption = 'Customer Demo List';
    PageType = List;
    SourceTable = "CustomerDemo";
    UsageCategory = Lists;
    ApplicationArea = All;
    CardPageId = "CustomerDemo Card";
    Editable = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(CreateSampleData)
            {
                Caption = 'Create Sample Data (Codeunit Demo)';
                ApplicationArea = All;
                Image = Create;

                trigger OnAction()
                var
                    CustDemoMgt: Codeunit "CustomerDemo Management";
                begin
                    CustDemoMgt.CreateSampleRecords();
                    CurrPage.Update(false);
                end;
            }

            action(DeleteLowBalance)
            {
                Caption = 'Delete Low-Balance Customers';
                ApplicationArea = All;
                Image = Delete;

                trigger OnAction()
                var
                    CustDemoMgt: Codeunit "CustomerDemo Management";
                begin
                    CustDemoMgt.DeleteLowBalance();
                    CurrPage.Update(false);
                end;
            }
        }
    }
}