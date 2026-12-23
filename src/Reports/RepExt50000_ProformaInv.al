reportextension 50000 "Proforma Invoice Ext" extends "Standard Sales - Pro Forma Inv"
{
    dataset
    {
        add(Header)
        {
            column(CompanyBankAccount; CompanyBankAccount."No.")
            {
            }
            column(CompanyBankName; CompanyBankAccount.Name)
            {
            }
            column(CompanyBankAccountNo; CompanyBankAccount."Bank Account No.")
            {
            }
        }
    }

    rendering
    {
        layout(ProFormaInvoiceRDLC)
        {
            Type = RDLC;
            LayoutFile = 'Layouts/StandardSalesProFormaInv.rdl';
            Caption = 'Pro Forma Invoice';
            Summary = 'Pro Forma Invoice RDLC layout';
        }
    }

    trigger OnPreReport()
    var
        CompanyInformation: Record "Company Information";
    begin
        CompanyInformation.Get();
        if CompanyInformation."Bank Account No." <> '' then
            CompanyBankAccount.Get(CompanyInformation."Bank Account No.");
    end;

    var
        CompanyBankAccount: Record "Bank Account";
}

