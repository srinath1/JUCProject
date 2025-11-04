page 50102 "Customer Find Example"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Tasks;
    CaptionML = ENU = 'NAME', DAN = 'Navn';
    DeleteAllowed = false;
    Editable = false;

    layout
    {
        area(Content)
        {
            group(Search)
            {
                Caption = 'Customer Search';
                field(CustomerNo; CustomerNo)
                {
                    ApplicationArea = All;
                    Caption = 'Customer No.';
                    ToolTip = 'Enter customer number to search';
                }
                field(SearchResult; SearchResult)
                {
                    ApplicationArea = All;
                    Caption = 'Search Result';
                    MultiLine = true;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(FindCustomer)
            {
                ApplicationArea = All;
                Caption = 'Find Customer';
                Image = Find;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    // Method 1: FIND with primary key
                    if Customer.Get(CustomerNo) then
                        SearchResult := StrSubstNo('Customer Found: %1 - %2', Customer."No.", Customer.Name)
                    else
                        SearchResult := 'Customer not found!';
                end;
            }

            action(FindFirstCustomer)
            {
                ApplicationArea = All;
                Caption = 'Find First Customer';
                Image = FirstRecord;

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    // Method 2: FIND('-') - Find first record
                    if Customer.Find('-') then
                        SearchResult := StrSubstNo('First Customer: %1 - %2', Customer."No.", Customer.Name)
                    else
                        SearchResult := 'No customers found!';
                end;
            }

            action(FindLastCustomer)
            {
                ApplicationArea = All;
                Caption = 'Find Last Customer';
                Image = LastRecord;

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    // Method 3: FIND('+') - Find last record
                    if Customer.Find('+') then
                        SearchResult := StrSubstNo('Last Customer: %1 - %2', Customer."No.", Customer.Name)
                    else
                        SearchResult := 'No customers found!';
                end;
            }

            action(IsEmptyExample)
            {
                ApplicationArea = All;
                Caption = 'Check If Customer Table Is Empty';
                Image = CheckList;

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    // Check if the Customer table is empty
                    if Customer.IsEmpty() then
                        SearchResult := 'Customer table is empty.'
                    else
                        SearchResult := 'Customer table has records.';
                end;
            }

            action(FindSetExample)
            {
                ApplicationArea = All;
                Caption = 'Find Multiple Customers';
                Image = FindMultiple;

                trigger OnAction()
                var
                    Customer: Record Customer;
                    CustomerCount: Integer;
                    OutputText: Text;
                begin
                    // Method 4: FINDSET - Find multiple records with sorting
                    if Customer.FindSet() then begin
                        repeat
                            CustomerCount += 1;
                            if CustomerCount <= 5 then // Show only first 5
                                OutputText += StrSubstNo('%1. %2 - %3\', CustomerCount, Customer."No.", Customer.Name);
                        until Customer.Next() = 0;

                        SearchResult := StrSubstNo('Found %1 customers. First 5:\%2', CustomerCount, OutputText);
                    end else
                        SearchResult := 'No customers found!';
                end;
            }
        }
    }

    var
        CustomerNo: Code[20];
        SearchResult: Text;
}