<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Gender.aspx.cs" Inherits="Gender" %>

<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Gestion des Genres</title>
</head>
<body>
    <form id="form1" runat="server">
        <script type="text/ecmascript">


            function GridMenuItemAppClick(e) {
                if (e.item == null) return;
                var name = e.item.name;

                //alert(name);


                if (name == "mAdd") GridGender.AddNewRow();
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
        <dx:ASPxGridView ID="GridGender" runat="server" AutoGenerateColumns="False" KeyFieldName="ID_Gender"
            DataSourceID="sqlGender" Width="100%" Theme="Office365">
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
                            <ClientSideEvents Click="function(s,e){ GridGender.AddNewRow();  }" />
                        </dx:ASPxButton>
                    </HeaderTemplate>
                </dx:GridViewCommandColumn>
                <dx:GridViewDataTextColumn FieldName="Libelle" Caption="Genre" />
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

        <asp:SqlDataSource ID="sqlGender" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Gender_Select" SelectCommandType="StoredProcedure"
            InsertCommand="Gender_Inser" InsertCommandType="StoredProcedure"
            UpdateCommand="Gender_Update" UpdateCommandType="StoredProcedure"
            DeleteCommand="Gender_Delete" DeleteCommandType="StoredProcedure">
            <InsertParameters>
                <asp:Parameter Name="Libelle" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="Libelle" Type="String" />
                <asp:Parameter Name="ID_Gender" Type="Int32" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="ID_Gender" Type="Int32" />
            </DeleteParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
