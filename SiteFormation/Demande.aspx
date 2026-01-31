<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Demande.aspx.cs" Inherits="Demande" %>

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


                if (name == "mAdd") GridDemande.AddNewRow();
                if (name == "EditAP") updateAP();
                if (name == "AccepterAP") AccepterAP();
                if (name == "AccepterTache") AccepterTache();
            }



        </script>


        <h1>Liste des demandes de formation</h1>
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
        <dx:ASPxGridView ID="GridDemande" runat="server" KeyFieldName="ID_Besoin" Theme="Office365"
            Width="100%" DataSourceID="sqlDemande">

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
                            <ClientSideEvents Click="function(s,e){ GridDemande.AddNewRow();  }" />
                        </dx:ASPxButton>
                    </HeaderTemplate>
                </dx:GridViewCommandColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Employe" Caption="Nom et Prénom">
                    <PropertiesComboBox DataSourceID="sqlEmploye" ValueField="ID_Employe"
                        TextField="Nom_Prenom" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDatacomboboxColumn FieldName="ID_Formation" Caption="Formation">
                    <propertiescombobox DataSourceID="sqlFormation" ValueField="ID_Formation"
                        TextField="Titre" DropDownStyle="DropDown" />
                </dx:GridViewDatacomboboxColumn>

                <dx:GridViewDataComboBoxColumn FieldName="ID_Session" Caption="Session">
                    <propertiescombobox DataSourceID="sqlSession" ValueField="ID_Session"
                        TextField="Date_Debut" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataColumn FieldName="Description"></dx:GridViewDataColumn>
                <dx:GridViewDataColumn FieldName="Date_Expression" Caption="Date dépot"></dx:GridViewDataColumn>
                <dx:GridViewDataComboBoxColumn FieldName="Est_Approuve" Caption="Approuvation">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Text="Oui" Value="Oui" />
                            <dx:ListEditItem Text="Non" Value="Non" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="Priorite">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Text="Elevé" Value="Elevé" />
                            <dx:ListEditItem Text="Moyenne" Value="Moyenne" />
                            <dx:ListEditItem Text="Faible" Value="Faible" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataColumn Caption="Action" Width="120px">
                    <DataItemTemplate>
                        <dx:ASPxButton ID="btnAffecter" runat="server" Text="Affecter" AutoPostBack="true"
                            Theme="Office365" OnClick="btnAffecter_Click" />
                    </DataItemTemplate>
                </dx:GridViewDataColumn>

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


        <asp:SqlDataSource ID="sqlDemande" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="BesoinFormation_Select" SelectCommandType="StoredProcedure"
            DeleteCommand="BesoinFormation_Delete" DeleteCommandType="StoredProcedure"
            InsertCommand="BesoinFormation_Inser" InsertCommandType="StoredProcedure"
            UpdateCommand="BesoinFormation_Update" UpdateCommandType="StoredProcedure">
            <DeleteParameters>
                <asp:Parameter Name="ID_Besoin" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="ID_Employe" Type="Int32" />
                <asp:Parameter Name="ID_Formation" Type="Int32" />
                <asp:Parameter Name="ID_Session" Type="Int32" />
                <asp:Parameter Name="Description" Type="String" />
                <asp:Parameter Name="Date_Expression" Type="DateTime" />
                <asp:Parameter Name="Est_Approuve" Type="String" />
                <asp:Parameter Name="Priorite" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="ID_Besoin" />
                <asp:Parameter Name="ID_Employe" Type="Int32" />
                <asp:Parameter Name="ID_Formation" Type="Int32" />
                <asp:Parameter Name="ID_Session" Type="Int32" />
                <asp:Parameter Name="Description" Type="String" />
                <asp:Parameter Name="Date_Expression" Type="DateTime" />
                <asp:Parameter Name="Est_Approuve" Type="String" />
                <asp:Parameter Name="Priorite" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>


        <asp:SqlDataSource ID="sqlEmploye" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Employe_Select" SelectCommandType="StoredProcedure">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formation_Select" SelectCommandType="StoredProcedure">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlSession" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="SessionFormation_Select" SelectCommandType="StoredProcedure">
        </asp:SqlDataSource>

    </form>
</body>
</html>
