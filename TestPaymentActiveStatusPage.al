page 50127 "PageActiveStatus"
{
    Caption = 'Member_Credit_TestActiveStatus';
    PageType = Card;
    SourceTable = "TestActiveStatus";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        if Rec.Status = Rec.status::Active then
                            Rec.AllowedCreditLimit := 10000
                        else
                            if Rec.Status = Rec.status::Inactive then
                                Rec.AllowedCreditLimit := 100
                    end;
                }

                field(MemberType; memberType)
                {
                    ApplicationArea = All;
                    Caption = 'Member Type';
                    // Editable = false; // Since it's from variable
                }

                field(AllowedCreditLimit; Rec.AllowedCreditLimit)
                {
                    ApplicationArea = All;
                }

                field(PayStatus; paystatus1.PayStatus)
                {
                    ApplicationArea = All;
                    Caption = 'Pay Status';
                    //   Editable = false; // From related record

                    trigger OnValidate()
                    begin
                        if paystatus1.PayStatus = paystatus1.PayStatus::Card then
                            //  Rec.Status := Rec.Status::Active;
                            Rec.AllowedCreditLimit := 10000
                        else
                            if paystatus1.PayStatus = paystatus1.PayStatus::Cash then
                                //Rec.Status := Rec.Status::Inactive;
                                Rec.AllowedCreditLimit := 5000
                            else
                                if paystatus1.PayStatus = paystatus1.PayStatus::UPI then
                                    //Rec.Status := Rec.Status::Inactive;
                                    Rec.AllowedCreditLimit := 2000
                    end;
                }
            }
        }
    }



    var
        paystatus1: Record "TestPaymentStatus";  // Actually used to hold PayStatus from Simple Member
        memberType: Text[50];
}