pageextension 50111 "CustomerListRewardExtension" extends "Customer Card"
{
  
    layout
    {
        addafter("Name")
        {
            field(RewardLevel; RewardLevel)
            {
                ApplicationArea = All;
                Caption = 'Reward Level';
                ToolTip = 'Customer reward level';
                Editable = false;
            }
            field(RewardPoints; Rec.RewardPoints)
            {
                ApplicationArea = All;
                Caption = 'Reward Points';
                ToolTip = 'Customer reward points';
                Editable = false;
            }
        }
    }

    var
        RewardLevel: Text[50];
}