page 50101 "Customer Status List"
{
    PageType = List;
    SourceTable = "Customer_Status";
    Caption = 'Customer Status List';
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Customer Status Card";
    Permissions = tabledata "Customer_Status" = rimd;
    PopulateAllFields = true;
    RefreshOnActivate = true;
    SaveValues = true;
    ShowFilter = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    TableRelation = Customer_Status."No.";
                }
                field(StatusCode; Rec.StatusCode)
                {
                    ApplicationArea = All;
                    //  TableRelation = Customer_Status;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;

                }
                field(AllowCreditLimit; Rec.AllowCreditLimit)
                {
                    ApplicationArea = All;
                }

            }
        }
    }
    var
        StatusCode: Code[20];
}