tableextension 50100 RewardCustomerext extends Customer

{
    fields
    {
        // Add changes to table fields here
        field(5001;RewardPoints;Integer)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            Caption = 'Reward Points';
        }
    }
    
    keys
    {
        // Add changes to keys here
    }
    
}