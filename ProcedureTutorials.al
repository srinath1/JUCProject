table 50122 "CustomerDemo"
{
    Caption = 'Customer Demo';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name';
        }
        field(3; Balance; Decimal)
        {
            Caption = 'Balance';
            DecimalPlaces = 2 : 2;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
}