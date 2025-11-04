table 50132 "TestActiveStatus"
{
    Caption = 'Member Credit';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = "TestPaymentStatus"."No.";
            // Links to the "No." field in Simple Member table
        }

        field(2; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Active,Inactive;
            OptionCaption = 'Active,Inactive';
        }

        field(3; AllowedCreditLimit; Decimal)
        {
            Caption = 'Allowed Credit Limit';
            DecimalPlaces = 2 : 2;
            MinValue = 0;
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