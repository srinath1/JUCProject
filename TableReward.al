table 50102 "TableRewardLevel"
{
    DataClassification = ToBeClassified;
    Caption = 'Table Reward Level';

    fields
    {
        field(1; Level; Text[50])
        {
            Caption = 'Level';
            DataClassification = ToBeClassified;
        }
        field(2; MinimumRewardPoints; Integer)
        {
            Caption = 'Minimum Reward Points';
            DataClassification = ToBeClassified;
            MinValue = 0;
            NotBlank = true;
            trigger OnValidate()
            var
                RewardLevel: Record "TableRewardLevel";
                tempPoint: Integer;
            begin
                tempPoint := MinimumRewardPoints;
                RewardLevel.SetRange(MinimumRewardPoints, tempPoint);
                if RewardLevel.IsEmpty() then
                    Error('Minimum Reward Points must be unique.');

            end;
        }

    }

    keys
    {
        key(PK; Level)
        {
            Clustered = true;
        }
        key(unique; MinimumRewardPoints)
        {
            Unique = true;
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
        Validate(MinimumRewardPoints);

    end;

    trigger OnModify()
    begin
        Validate(MinimumRewardPoints);

    end;



}