table 50100 "PaymentEntry"
{
    Caption = 'PaymentStatus';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Integer)
        {
            Caption = 'No.';
            AutoIncrement = true;  // Optional: auto-increment
        }

        field(2; PaytStatus; Option)
        {
            Caption = 'Payment Status';
            OptionMembers = Card,Cash,UPI;
            OptionCaption = 'Card,Cash,UPI';
        }

        field(3; MemberType; Text[50])
        {
            Caption = 'Member Type';
        }
        field(4; Status; Enum Status)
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