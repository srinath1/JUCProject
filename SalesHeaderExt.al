tableextension 50112 "Sales Header Ext" extends "Sales Header"
{
    fields
    {
        field(50100; "Customer Status Code"; Code[10])
        {
            Caption = 'Customer Status';
            TableRelation = "Customer Status";   // <-- creates the lookup

            trigger OnValidate()
            begin
                if Rec."Customer Status Code" <> '' then
                    if CustStatus.Get(Rec."Customer Status Code") then
                        Rec."Customer Status Description" := CustStatus.Description;
            end;
        }
        field(50101; "Customer Status Description"; Text[50])
        {
            Caption = 'Customer Status Description';
            Editable = false;
        }
    }

    var
        CustStatus: Record "Customer Status";
}