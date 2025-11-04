table 50103 "Customer_Status"
{
    Caption = 'ActiveStatus';
    DataClassification = CustomerContent;
    LookupPageId = "Customer Status List";


    fields
    {
        field(1; "No."; Integer)
        {
            Caption = 'No.';
            AutoIncrement = true;
            TableRelation = Customer_Status."No.";
        }
        field(5; "StatusCode"; Code[20])
        {
            Caption = 'No.';
            // TableRelation = Customer_Status."No.";
        }

        field(2; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Active,Inactive;
            OptionCaption = 'Active,Inactive';

        }

        field(3; AllowCreditLimit; Decimal)
        {
            Caption = 'Allowed Credit Limit';
            MinValue = 0;
            DecimalPlaces = 2 : 2;
        }
        field(4; StatusNew; Enum Status)
        {
            Caption = 'Status';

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