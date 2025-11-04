table 50104 "ActivationCodeTable"
{
    DataClassification = ToBeClassified;
    Caption = 'Activation Code Table';

    fields
    {
        field(1; ActivationCode; Text[50])
        {
            Caption = 'Activation Code';
            Description = 'Stores the activation code for rewards.';
        }
        field(2; DateActivated; DateTime)
        {
            DataClassification = ToBeClassified;
            Caption = 'Date Activated';
            Description = 'The date and time when the activation code was used.';
        }
        field(3; Expirationdate; DateTime)
        {
            DataClassification = ToBeClassified;
            Caption = 'Expiration Date';
            Description = 'The date and time when the activation code expires.';
        }

    }


    keys
    {
        key(PK; ActivationCode)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}