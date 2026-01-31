<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Certificat.aspx.cs" Inherits="Certificat" %>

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


                if (name == "mAdd") GridCertif.AddNewRow();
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
        <dx:ASPxGridView ID="GridCertif" runat="server" KeyFieldName="ID_Certification" Theme="Office365" Width="100%" DataSourceID="sqlCertification">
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
                            <ClientSideEvents Click="function(s,e){ GridCertif.AddNewRow();  }" />
                        </dx:ASPxButton>
                    </HeaderTemplate>
                </dx:GridViewCommandColumn>
                <dx:GridViewDataColumn FieldName="Nom"></dx:GridViewDataColumn>
                <dx:GridViewDataColumn FieldName="Date_Obtention" Caption="Date d'obtention"></dx:GridViewDataColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Formation" Caption="Formations">
                    <PropertiesComboBox DataSourceID="SqlFormation" ValueField="ID_Formation"
                        TextField="Titre" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Employe" Caption="Nom et Prénom">
                    <PropertiesComboBox DataSourceID="sqlEmploye" ValueField="ID_Employe"
                        TextField="Nom_Prenom" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
            </Columns>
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
            <SettingsSearchPanel Visible="true" />
            <Settings VerticalScrollableHeight="300" />
            <SettingsPager PageSize="10">
                <PageSizeItemSettings Visible="true" ShowAllItem="true" />
            </SettingsPager>
            <SettingsEditing Mode="Batch"></SettingsEditing>
            <SettingsBehavior AllowSelectByRowClick="true" />
        </dx:ASPxGridView>




        <script type="text/javascript">
            function OnToolbarItemClick(s, e) {
                if (IsCustomExportToolbarCommand(e.item.name)) {
                    e.processOnServer = true;
                    e.usePostBack = true;
                }
            }
            function IsCustomExportToolbarCommand(command) {
                return command == "CustomExportToXLS" || command == "CustomExportToXLSX";
            }
        </script>


        <asp:SqlDataSource ID="sqlCertification" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Certification_Select" SelectCommandType="StoredProcedure"
            DeleteCommand="Certification_Delete" DeleteCommandType="StoredProcedure"
            InsertCommand="Certification_Inser" InsertCommandType="StoredProcedure"
            UpdateCommand="Certification_Update" UpdateCommandType="StoredProcedure">
            <DeleteParameters>
                <asp:Parameter Name="ID_Certification" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="Nom" />
                <asp:Parameter Name="Date_Obtention" />
                <asp:Parameter Name="ID_Formation" />
                <asp:Parameter Name="ID_Employe" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="ID_Certification" />
                <asp:Parameter Name="Nom" />
                <asp:Parameter Name="Date_Obtention" />
                <asp:Parameter Name="ID_Formation" />
                <asp:Parameter Name="ID_Employe" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlEmploye" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Employe_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

    </form>
</body>
</html>
