// Layer 1: Internal Business Logic
codeunit 50110 "Order Calculator"
{
    // INTERNAL - complex calculations that might change
    internal procedure CalculateLineAmount(quantity: Decimal; unitPrice: Decimal; discount: Decimal): Decimal
    begin
        exit(quantity * unitPrice * (1 - discount / 100));
    end;

    // INTERNAL - tax calculation rules
    internal procedure CalculateTax(amount: Decimal; taxRate: Decimal): Decimal
    begin
        exit(amount * taxRate / 100);
    end;
}

// Layer 2: Internal Service Layer
codeunit 50111 "Order Service"
{
    // INTERNAL - full order processing
    internal procedure ProcessCompleteOrder(var salesHeader: Record "Sales Header")
    var
        OrderCalculator: Codeunit "Order Calculator";
        SalesLine: Record "Sales Line";
        LineAmount: Decimal;
    begin
        SalesLine.SetRange("Document Type", salesHeader."Document Type");
        SalesLine.SetRange("Document No.", salesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                LineAmount := OrderCalculator.CalculateLineAmount(
                    SalesLine.Quantity, 
                    SalesLine."Unit Price", 
                    SalesLine."Line Discount %");
                // Process line...
            until SalesLine.Next() = 0;
    end;
}

// Layer 3: Public API
codeunit 50112 "Public Order API"
{
    // PUBLIC - simple, stable API for external callers
    procedure CreateSalesOrder(customerNo: Code[20]): Code[20]
    var
        SalesHeader: Record "Sales Header";
        OrderService: Codeunit "Order Service";
    begin
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader."No." := ''; // Let system assign
        SalesHeader."Sell-to Customer No." := customerNo;
        SalesHeader.Insert();

        // Use internal service
        OrderService.ProcessCompleteOrder(SalesHeader);

        exit(SalesHeader."No.");
    end;
}