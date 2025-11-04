codeunit 50114 "Insert Sample Status"
{
    trigger OnRun()
    var
        CustStatus: Record "Customer Status";
    begin
        if CustStatus.IsEmpty then begin
            CustStatus.Init();
            CustStatus."Code" := 'ACTIVE';
            CustStatus.Description := 'Active Customer';
            CustStatus.Insert();

            CustStatus.Init();
            CustStatus."Code" := 'INACTIVE';
            CustStatus.Description := 'Inactive Customer';
            CustStatus.Insert();
        end;
    end;
}