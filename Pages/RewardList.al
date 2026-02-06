page 50102 "Reward List"
{
    PageType = List;
    UsageCategory = Lists;
    SourceTable = Reward;
    ContextSensitiveHelpPage = 'sales-reward';

    // The "CardPageId" is set to the Reward Card previously created.
    // This will allow users to open records from the list in the "Reward Card" page.
    CardPageId = "Reward Card";

    layout
    {
        area(Content)
        {
            repeater(Rewards)
            {
                field("Reward ID"; Rec."Reward ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the level of reward that the customer has at this point';
                }

                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }

                field("Discount Percentage"; Rec."Discount Percentage")
                {
                    ApplicationArea = All;
                }

                field("Minimum Purchase"; Rec."Minimium Purchase")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
        // area(Factboxes)
        // {

        // }
    }

    // actions
    // {
    //     area(Processing)
    //     {
    //         action(ActionName)p
    //         {

    //             trigger OnAction()
    //             begin

    //             end;
    //         }
    //     }
    // }
}