codeunit 50100 "CustomerDemo Management"
{
    /// <summary>
    /// Demonstrates init() + insert()
    /// </summary>
    procedure CreateSampleRecords()
    var
        Cust: Record "CustomerDemo";
    begin
        // ---- 1. init() + insert() ----
        Cust.Init();                       // clears & sets defaults
        Cust."No." := 'CUST001';
        Cust.Name := 'Acme Corp';
        Cust.Balance := 12500.75;
        Cust.Insert(true);                 // true = run OnInsert trigger

        Cust.Init();
        Cust."No." := 'CUST002';
        Cust.Name := 'Beta Ltd';
        Cust.Balance := 340.00;
        Cust.Insert(true);
    end;

    /// <summary>
    /// Demonstrates reset(), setrange(), next(), delete()
    /// </summary>
    procedure DeleteLowBalance()
    var
        Cust: Record "CustomerDemo";
    begin
        // ---- 2. reset() ----
        Cust.Reset();                      // removes any previous filters

        // ---- 3. setrange() + next() + delete() ----
        Cust.SetRange(Balance, 0, 500);    // low-balance filter
        if Cust.FindSet() then
            repeat
                Cust.Delete(true);         // true = run OnDelete trigger
            until Cust.Next() = 0;     // returns 0 when no more rows
    end;

    /// <summary>
    /// Simple loop with next() – returns a message with all names
    /// </summary>
    procedure ShowAllNames()
    var
        Cust: Record "CustomerDemo";
        Names: Text;
    begin
        Cust.Reset();
        if Cust.FindSet() then
            repeat
                Names += Cust.Name + ', ';
            until Cust.Next() = 0;

        if Names <> '' then
            Names := CopyStr(Names, 1, StrLen(Names) - 2);

        Message('All customers: %1', Names);
    end;
}