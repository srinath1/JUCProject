report 50100 MyReport
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = LayoutName;

    dataset
    {
        dataitem(DataItemName; Customer)
        {
            column(ColumnName; Name)
            {

            }
        }
    }


    rendering
    {
        layout(LayoutName)
        {
            Type = Excel;
            LayoutFile = 'mySpreadsheet.xlsx';
        }
    }

    var
        myInt: Integer;

    trigger OnPreReport()
    begin
        if CurrReport.Preview then
            Message('Previewing the report');
    end;
}