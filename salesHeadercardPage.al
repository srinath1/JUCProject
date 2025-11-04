pageextension 50113 "Sales Order Ext" extends "Sales Order"
{
    layout
    {
        addafter("Sell-to Customer Name")
        {
            field("Customer Status Code"; Rec."Customer Status Code")
            {
                ApplicationArea = All;
                ToolTip = 'Select a customer status from the lookup list.';
            }
            field("Customer Status Description"; Rec."Customer Status Description")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Select a customer status from the description list.';
            }
        }
    }
}