table 50131 "TestPaymentStatus"
{
    Caption = 'Simple Member';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Integer)
        {
            Caption = 'No.';
            AutoIncrement = true;  // Optional: auto-increment
        }

        field(2; PayStatus; Option)
        {
            Caption = 'Payment Status';
            OptionMembers = Card,Cash,UPI;
            OptionCaption = 'Card,Cash,UPI';
        }

        field(3; MemberType; Option)
        {
            Caption = 'Member Type';
            OptionMembers = Gold,Silver,Platinum;
            OptionCaption = 'Gold,Silver,Platinum';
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