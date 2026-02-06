codeunit 50105 RewardInstallCode
{
    // Set the codeunit to be an install codeunit. 
    Subtype = Install;

    trigger OnInstallAppPerCompany();

    var
        Reward: Record Reward;

    begin
        // if reward table is empty , insert the default rewards
        if Reward.IsEmpty() then begin
            InsertDefaultRewards();
        end;

    end;

    // Insert the GOLD, SILVER, BRONZE reward levels
    procedure InsertDefaultRewards()
    begin
        InsertRewardLevel('GOLD', 'Gold Level', 20);
        InsertRewardLevel('SILVER', 'Silver Level', 10);
        InsertRewardLevel('BRONZE', 'Bronze Level', 5);
    end;


    procedure InsertRewardLevel(ID: Code[30]; Description: Text[250]; Discount: Decimal)
    var
        Reward: Record Reward;

    begin
        Reward.Init();
        Reward."Reward ID" := ID;
        Reward.Description := Description;
        Reward."Discount Percentage" := Discount;
        Reward.Insert();
    end;
}