page 50112 "Customer_Status_List_1"
{
    Caption = 'Customer Status List_1';
    PageType = List;
    SourceTable = "Customer Status";
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;   // lookup pages are usually read-only

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Select a customer status from the lookup list Test.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}