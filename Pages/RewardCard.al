page 50101 "Reward Card"
{
    PageType = Card;
    UsageCategory = Tasks;
    SourceTable = Reward;

    layout
    {
        area(Content)
        {
            group(Reward)
            {
                field("Reward Id"; Rec."Reward ID")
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
                }
            }
        }
    }

    // actions
    // {
    //   area(Processing)
    //   {
    //     action(ActionName)
    //     {

    //       trigger OnAction()
    //       begin

    //       end;
    //     }
    //   }
    // }

    // var
    //   myInt: Integer;
}