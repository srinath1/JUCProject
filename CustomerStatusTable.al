table 50110 "Customer Status"
{
    Caption = 'Customer Status';
    DataClassification = CustomerContent;

    // This is the page that opens when the user clicks the lookup button
    LookupPageId = "Customer_Status_List_1";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}