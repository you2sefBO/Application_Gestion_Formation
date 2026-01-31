<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SessionEmploye.aspx.cs" Inherits="SessionEmploye" %>

<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Formations & Employés</title>
</head>
<body>

    <script type="text/javascript">
        function FunAddSession() {
            window.parent.AddSession();

        }
    </script>

    <form id="form1" runat="server">
        <h1>Sessions de Formation</h1>
        <dx:ASPxSplitter ID="ASPxSplitter1" runat="server" Orientation="Horizontal" Width="100%" Height="800px">
            <Panes>
                <dx:SplitterPane Size="30%" Name="SessionsPane">
                    <ContentCollection>
                        <dx:SplitterContentControl runat="server">
                            <dx:ASPxGridView ID="GridSession" ClientInstanceName="GridSession" runat="server" DataSourceID="sqlSessionFormation"
                                KeyFieldName="ID_Session" Width="100%" Theme="Office365" AutoGenerateColumns="false">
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
                                                <ClientSideEvents Click="FunAddSession" />
                                            </dx:ASPxButton>
                                        </HeaderTemplate>
                                    </dx:GridViewCommandColumn>
                                    <dx:GridViewDataColumn FieldName="Titre" Caption="Formations" />
                                    <dx:GridViewDataColumn FieldName="Date_Debut" />
                                    <dx:GridViewDataColumn FieldName="Date_Fin" />
                                    <dx:GridViewDataComboBoxColumn FieldName="Statut">
                                        <PropertiesComboBox>
                                            <Items>
                                                <dx:ListEditItem Text="Terminé" Value="Terminé" />
                                                <dx:ListEditItem Text="En cours" Value="En cours" />
                                                <dx:ListEditItem Text="Annulé" Value="Annulé" />
                                            </Items>
                                        </PropertiesComboBox>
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

                                <SettingsBehavior AllowFocusedRow="true" />
                                <ClientSideEvents FocusedRowChanged="function(s, e) {
     var sessionId = s.GetRowKey(s.GetFocusedRowIndex());
     CallbackPanel.PerformCallback(sessionId);
 }" />
                            </dx:ASPxGridView>

                        </dx:SplitterContentControl>
                    </ContentCollection>
                </dx:SplitterPane>



                <dx:SplitterPane Size="70%" Name="EmployesPane">
                    <ContentCollection>
                        <dx:SplitterContentControl runat="server">
                            <dx:ASPxCallbackPanel ID="CallbackPanel" runat="server" ClientInstanceName="CallbackPanel" OnCallback="CallbackPanel_Callback">
                                <PanelCollection>
                                    <dx:PanelContent>
                                        <dx:ASPxFormLayout ID="ASPxFormLayout1" ClientInstanceName="FormFilter" runat="server" CssClass="formLayout" Theme="Office365">
                                            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                                            <Items>
                                                <dx:LayoutGroup Caption="Nouvelle Session" GroupBoxStyle-Caption-ForeColor="Black" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="2" ClientVisible="true">
                                                    <GroupBoxStyle Caption-OffsetX="1" Caption-BackColor="#edf3f4"></GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="Titre">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxComboBox ID="cmbFormation" runat="server" DataSourceID="sqlFormation"
                                                                        ValueField="Titre" TextField="Titre" Width="100%" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem Caption="Date de début" FieldName="Date_Debut">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                                    <dx:ASPxDateEdit ID="ASPxCalendar1" runat="server" Width="100%" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>

                                                        <dx:LayoutItem FieldName="Date de Fin">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxDateEdit ID="ASPxCalendar2" runat="server" Width="100%" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>

                                                        <dx:LayoutItem FieldName="Statut">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" Width="100%">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="Terminé" Value="Terminé" />
                                                                            <dx:ListEditItem Text="En cours" Value="En cours" />
                                                                            <dx:ListEditItem Text="Annulé" Value="Annulé" />
                                                                        </Items>
                                                                    </dx:ASPxComboBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>

                                                    </Items>

                                                </dx:LayoutGroup>



                                            </Items>
                                        </dx:ASPxFormLayout>

                                        <br />

                                        <br />

                                        <dx:ASPxGridView ID="GridEmploye" runat="server" KeyFieldName="ID_Employe"
                                            Width="100%" DataSourceID="sqlEmploye" AutoGenerateColumns="False" Theme="Office365">
                                            <Columns>

                                                <dx:GridViewDataColumn FieldName="Nom_Prenom" Caption="Nom et Prénom" />
                                                <dx:GridViewDataColumn FieldName="Email" />
                                                <dx:GridViewDataColumn FieldName="Poste" />
                                                <dx:GridViewDataColumn FieldName="Service" />
                                                <dx:GridViewDataColumn FieldName="Nom_Manager" />
                                            </Columns>

                                            <SettingsBehavior AllowFocusedRow="true" />
                                        </dx:ASPxGridView>
                                    </dx:PanelContent>
                                </PanelCollection>
                            </dx:ASPxCallbackPanel>
                        </dx:SplitterContentControl>
                    </ContentCollection>
                </dx:SplitterPane>
            </Panes>
        </dx:ASPxSplitter>


        <asp:SqlDataSource ID="sqlEmploye" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Employe_Select_BySession" SelectCommandType="StoredProcedure">
            <SelectParameters>
                <asp:Parameter Name="ID_Session" Type="Int32" DefaultValue="0" />
            </SelectParameters>
        </asp:SqlDataSource>


        <asp:SqlDataSource ID="sqlSessionFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="SessionFormation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
    </form>
</body>
</html>
