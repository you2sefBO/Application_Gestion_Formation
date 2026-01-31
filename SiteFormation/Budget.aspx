<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Budget.aspx.cs" Inherits="Budget" %>

<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <script type="text/ecmascript">


            function GridMenuItemAppClick(e) {
                if (e.item == null) return;
                var name = e.item.name;

                //alert(name);


                if (name == "mAdd") GridBudget.AddNewRow();
                if (name == "EditAP") updateAP();
                if (name == "AccepterAP") AccepterAP();
                if (name == "AccepterTache") AccepterTache();
            }



        </script>



        <dx:ASPxMenu ID="ASPxMenuAction" runat="server" EnableTheming="True" Theme="Office365" AutoPostBack="false" Width="100%" ItemAutoWidth="false">
            <ClientSideEvents ItemClick="function(s,e){ GridMenuItemAppClick(e);  }" />
            <Items>
                <dx:MenuItem Name="mManageTypeDocument" Text="Systèm ">
                    <Image IconID="actions_viewsetting_16x16devav" Width="16px" Height="16px"></Image>
                    <SubMenuItemStyle Width="150px"></SubMenuItemStyle>
                    <Items>
                        <dx:MenuItem Name="mAdd" Text="Ajouter">
                            <Image IconID="actions_add_16x16office2013" Width="16px"></Image>
                        </dx:MenuItem>
                        <dx:MenuItem Name="mDelete" Text="Supprimer">
                            <Image IconID="actions_cancel_16x16office2013"></Image>
                        </dx:MenuItem>
                    </Items>
                </dx:MenuItem>
            </Items>
        </dx:ASPxMenu>
        <br />
        <dx:ASPxGridView ID="GridBudget" ClientInstanceName="GridBudget" runat="server" DataSourceID="sqlBudget"
            KeyFieldName="ID_Budget" Width="100%" Theme="Office365" AutoGenerateColumns="false">
            <Columns>
                
                <dx:GridViewCommandColumn ButtonType="Image" Caption=" " Width="30px"
                    ShowSelectCheckbox="false" Visible="true" VisibleIndex="0"
                    ShowEditButton="false"
                    ShowUpdateButton="true"
                    ShowDeleteButton="true"
                    ShowCancelButton="true">
                    <HeaderTemplate>
                        <dx:ASPxButton HorizontalAlign="Center" runat="server" Text=" " RenderMode="Link" AutoPostBack="false">
                            <Image IconID="iconbuilder_actions_add_svg_16x16" Width="16px"></Image>
                            <ClientSideEvents Click="function(s,e){ GridBudget.AddNewRow();  }" />
                        </dx:ASPxButton>
                    </HeaderTemplate>
                </dx:GridViewCommandColumn>
                <dx:GridViewDataColumn FieldName="annee" />
                <dx:GridViewDataColumn FieldName="budget_total" />
                <dx:GridViewDataColumn FieldName="budget_consomme" />
                <dx:GridViewDataColumn FieldName="budget_restant" />
            </Columns>
            <SettingsEditing Mode="Batch"></SettingsEditing>
            <SettingsBehavior AllowFocusedRow="true" />
            <SettingsCommandButton>
                <EditButton>
                    <Image IconID="iconbuilder_actions_edit_svg_16x16" Width="16px">
                    </Image>
                </EditButton>
                <DeleteButton>
                    <Image IconID="iconbuilder_actions_delete_svg_16x16" Width="16px">
                    </Image>
                </DeleteButton>
                <CancelButton>
                    <Image IconID="iconbuilder_actions_undo_svg_16x16" Width="16px">
                    </Image>
                </CancelButton>
                <UpdateButton>
                    <Image IconID="iconbuilder_actions_edit_svg_16x16" Width="16px">
                    </Image>
                </UpdateButton>
            </SettingsCommandButton>
        </dx:ASPxGridView>


        <asp:SqlDataSource ID="sqlBudget" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="BudgetFormation_Select" SelectCommandType="StoredProcedure"
            DeleteCommand="BudgetFormation_Delete" DeleteCommandType="StoredProcedure"
            InsertCommand="BudgetFormation_Inser" InsertCommandType="StoredProcedure"
            UpdateCommand="BudgetFormation_Update" UpdateCommandType="StoredProcedure">
            <DeleteParameters>
                <asp:Parameter Name="ID_Budget" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="budget_total" />
                <asp:Parameter Name="budget_consomme" />
                <asp:Parameter Name="budget_restant" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="ID_Budget" />
                <asp:Parameter Name="annee" />
                <asp:Parameter Name="budget_total" />
                <asp:Parameter Name="budget_consomme" />
                <asp:Parameter Name="budget_restant" />
            </UpdateParameters>
        </asp:SqlDataSource>

    </form>
</body>
</html>
