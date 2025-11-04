page 50122 TryFuncError
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    // SourceTable = TableName;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                // field(Name; NameSource)
                // {

                // }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin
                    if MyTryFunction() then
                        Message('Try function executed without error.')
                    else
                        Message('An error occurred in the try function.');

                end;
            }
        }
    }

    [TryFunction]
    local procedure MyTryFunction()
    begin
        Error('This is a try function error example.');
    end;


    var
        myInt: Integer;

}