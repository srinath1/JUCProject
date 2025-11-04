page 50115 "Customer Status Setup"
{
    Caption = 'Customer Status Setup';
    PageType = Card;
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'Sample Data';
                InstructionalText = 'Click the button to insert sample status codes.';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(InsertSampleData)
            {
                Caption = 'Insert Sample Status Data';
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;

                trigger OnAction()
                var
                    InsertSample: Codeunit "Insert Sample Status";
                begin
                    InsertSample.Run();
                    Message('Sample data inserted successfully!');
                end;
            }
        }
    }
}