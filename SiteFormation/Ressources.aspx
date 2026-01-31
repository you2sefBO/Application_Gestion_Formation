<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Ressources.aspx.cs" Inherits="Ressources " %>

<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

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


                if (name == "mAdd") GridEmplo.AddNewRow();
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
        <dx:ASPxGridView ID="GridEmplo" runat="server" KeyFieldName="ID_Employe"
            Width="100%" DataSourceID="sqlEmploye" AutoGenerateColumns="False" Theme="Office365">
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
                            <ClientSideEvents Click="function(s,e){ GridEmplo.AddNewRow();  }" />
                        </dx:ASPxButton>
                    </HeaderTemplate>
                </dx:GridViewCommandColumn>
                <dx:GridViewDataColumn FieldName="Nom_Prenom" Caption="Nom et Prénom" />
                <dx:GridViewDataColumn FieldName="Email" />
                <dx:GridViewDataComboBoxColumn FieldName="ID_Fonction" Caption="Poste">
                    <PropertiesComboBox DataSourceID="SqlFunction" ValueField="ID_Fonction"
                        TextField="Description" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Service" Caption="Service">
                    <PropertiesComboBox DataSourceID="SqlService" ValueField="ID_Service"
                        TextField="Description" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Manager" Caption="Manager">
                    <PropertiesComboBox DataSourceID="sqlEmploye" ValueField="ID_Manager"
                        TextField="Nom_Prenom" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Gender" Caption="Genre">
                    <PropertiesComboBox DataSourceID="sqlGender" ValueField="ID_Gender"
                        TextField="Libelle" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Formation" Caption="Formations">
                    <PropertiesComboBox DataSourceID="SqlFormation" ValueField="ID_Formation"
                        TextField="Titre" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Session" Caption="Date Début">
                    <PropertiesComboBox DataSourceID="sqlSessionFormation" ValueField="ID_Session"
                        TextField="Date_Debut" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataComboBoxColumn FieldName="ID_Session" Caption="Date Fin">
                    <PropertiesComboBox DataSourceID="sqlSessionFormation" ValueField="ID_Session"
                        TextField="Date_Fin" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>

                <dx:GridViewDataComboBoxColumn FieldName="ID_Certification" Caption="Certificats">
                    <PropertiesComboBox DataSourceID="sqlCertification" ValueField="ID_Certification"
                        TextField="Nom" DropDownStyle="DropDown" />
                </dx:GridViewDataComboBoxColumn>


                <dx:GridViewDataColumn FieldName="ID_Evaluation" Caption="Note" />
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
            <SettingsEditing Mode="Batch"></SettingsEditing>
            <SettingsBehavior AllowFocusedRow="true" />
        </dx:ASPxGridView>



        <asp:SqlDataSource ID="sqlEmploye" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Employe_Select" SelectCommandType="StoredProcedure"
            DeleteCommand="Employe_Delete" DeleteCommandType="StoredProcedure"
            UpdateCommand="Employe_Update" UpdateCommandType="StoredProcedure"
            InsertCommand="Employe_Inser" InsertCommandType="StoredProcedure">
            <DeleteParameters>
                <asp:Parameter Name="ID_Employe" />
            </DeleteParameters>
            <UpdateParameters>
                <asp:Parameter Name="ID_Employe" />
                <asp:Parameter Name="Nom_Prenom" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="ID_Fonction" Type="Int32" />
                <asp:Parameter Name="ID_Service" Type="Int32" />
                <asp:Parameter Name="ID_Manager" Type="Int32" />
                <asp:Parameter Name="ID_Formation" Type="Int32" />
                <asp:Parameter Name="ID_Certification" Type="Int32" />
                <asp:Parameter Name="ID_Gender" Type="Int32" />
                <asp:Parameter Name="ID_Session" Type="Int32" />
                <asp:Parameter Name="ID_Evaluation" Type="Int32" />
            </UpdateParameters>
            <InsertParameters>
                <asp:Parameter Name="Nom_Prenom" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="ID_Fonction" Type="Int32" />
                <asp:Parameter Name="ID_Service" Type="Int32" />
                <asp:Parameter Name="ID_Manager" Type="Int32" />
                <asp:Parameter Name="ID_Formation" Type="Int32" />
                <asp:Parameter Name="ID_Certification" Type="Int32" />
                <asp:Parameter Name="ID_Gender" Type="Int32" />
                <asp:Parameter Name="ID_Session" Type="Int32" />
                <asp:Parameter Name="ID_Evaluation" Type="Int32" />
            </InsertParameters>
        </asp:SqlDataSource>


        <asp:SqlDataSource ID="SqlFunction" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Fonction_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>


        <asp:SqlDataSource ID="SqlService" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Service_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>


        <asp:SqlDataSource ID="sqlFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>


        <asp:SqlDataSource ID="sqlCertification" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Certification_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlSessionFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="SessionFormation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlGender" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Gender_Select" SelectCommandType="StoredProcedure">
        </asp:SqlDataSource>


    </form>
</body>
</html>
