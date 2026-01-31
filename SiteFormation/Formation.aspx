<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Formation.aspx.cs" Inherits="Formation" %>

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


                if (name == "mAdd") GridFormation.AddNewRow();
                if (name == "EditAP") updateAP();
                if (name == "AccepterAP") AccepterAP();
                if (name == "AccepterTache") AccepterTache();
            }



        </script>


        <h1>Liste des formations disponibles</h1>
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
        <dx:ASPxGridView ID="GridFormation" ClientInstanceName="GridFormation" runat="server" DataSourceID="sqlFormation"
            KeyFieldName="ID_Formation" Width="100%" Theme="Office365" AutoGenerateColumns="false"
            OnCustomCallback="GridFormation_CustomCallback">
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
                            <ClientSideEvents Click="function(s,e){ GridFormation.AddNewRow(); }" />
                        </dx:ASPxButton>
                    </HeaderTemplate>
                </dx:GridViewCommandColumn>
                <dx:GridViewDataColumn FieldName="Titre" />
                <dx:GridViewDataColumn FieldName="Description" />
                <dx:GridViewDataComboBoxColumn FieldName="Domaine">
                    <PropertiesComboBox>
                        <Items>
                            <dx:ListEditItem Text="Langues" Value="Langues" />
                            <dx:ListEditItem Text="Développement" Value="Développement" />
                            <dx:ListEditItem Text="Réseau" Value="Réseau" />
                            <dx:ListEditItem Text="Sécurité" Value="Sécurité" />
                            <dx:ListEditItem Text="Communication" Value="Communication" />
                        </Items>
                    </PropertiesComboBox>
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Formateur" Caption="Formateur">
                    <PropertiesComboBox DataSourceID="sqlFormateurs" ValueField="ID_Formateur"
                        TextField="Nom_Prenom" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>

                <dx:GridViewDataComboBoxColumn FieldName="ID_Centre" Caption="Centre">
                    <PropertiesComboBox DataSourceID="sqlCentres" ValueField="ID_Centre"
                        TextField="Nom" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>

                <dx:GridViewDataColumn FieldName="Duree_Heures" Caption="Nombres d'heures" />
                <dx:GridViewDataColumn FieldName="NbPlaces" Caption="Nombres de places ouvertes" />
                <dx:GridViewDataTextColumn FieldName="Cout" UnboundType="Decimal">
                    <FooterCellStyle ForeColor="Red" Wrap="True" />
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:GridViewDataTextColumn>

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
            <Settings ShowFooter="true" />
            <SettingsBehavior AllowFocusedRow="true" />
            <SettingsEditing Mode="Batch"></SettingsEditing>
            <Settings ShowFooter="true" />

            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="Cout" SummaryType="Count" />
                <dx:ASPxSummaryItem FieldName="Cout" SummaryType="Sum" />
                <dx:ASPxSummaryItem FieldName="Cout" SummaryType="Min" />
                <dx:ASPxSummaryItem FieldName="Cout" SummaryType="Average" />
                <dx:ASPxSummaryItem FieldName="Cout" SummaryType="Max" />
                <dx:ASPxSummaryItem FieldName="Duree_Heures" SummaryType="Count" />
                <dx:ASPxSummaryItem FieldName="Duree_Heures" SummaryType="Sum" />
                <dx:ASPxSummaryItem FieldName="Duree_Heures" SummaryType="Min" />
                <dx:ASPxSummaryItem FieldName="Duree_Heures" SummaryType="Average" />
                <dx:ASPxSummaryItem FieldName="Duree_Heures" SummaryType="Max" />
            </TotalSummary>
        </dx:ASPxGridView>


        <asp:SqlDataSource ID="sqlFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formation_Select" SelectCommandType="StoredProcedure"
            DeleteCommand="Formation_Delete" DeleteCommandType="StoredProcedure"
            InsertCommand="Formation_Inser" InsertCommandType="StoredProcedure"
            UpdateCommand="Formation_Update" UpdateCommandType="StoredProcedure">
            <DeleteParameters>
                <asp:Parameter Name="ID_Formation" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="Titre" Type="String" />
                <asp:Parameter Name="Description" Type="String" />
                <asp:Parameter Name="Domaine" Type="String" />
                <asp:Parameter Name="Duree_Heures" Type="Int32" />
                <asp:Parameter Name="Cout" Type="Decimal" />
                <asp:Parameter Name="NbPlaces" Type="Int32" />
                <asp:Parameter Name="ID_Formateur" Type="Int32" />
                <asp:Parameter Name="ID_Centre" Type="Int32" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="ID_Formation" />
                <asp:Parameter Name="Titre" />
                <asp:Parameter Name="Description" />
                <asp:Parameter Name="Domaine" />
                <asp:Parameter Name="Nom_Formateur" />
                <asp:Parameter Name="Nom_Centre" />
                <asp:Parameter Name="Duree_Heures" />
                <asp:Parameter Name="Cout" />
                <asp:Parameter Name="NbPlaces" />
            </UpdateParameters>
        </asp:SqlDataSource>



        <asp:SqlDataSource ID="sqlFormateurs" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formateur_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>



        <asp:SqlDataSource ID="sqlCentres" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="CentreFormation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

    </form>
</body>
</html>
