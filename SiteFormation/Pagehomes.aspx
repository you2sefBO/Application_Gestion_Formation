<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Pagehomes.aspx.cs" Inherits="Pagehomes" %>

<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Formations & Employés</title>
</head>
<body>

    <script type="text/javascript">
        function FunAddFormation() {
            window.parent.AddFormation();

        }
    </script>

    <form id="form1" runat="server">
        <h1>Formation</h1>
        <dx:ASPxSplitter ID="ASPxSplitter1" runat="server" Orientation="Horizontal" Width="100%" Height="800px">
            <Panes>
                <dx:SplitterPane Size="25%" Name="FormationsPane">
                    <ContentCollection>
                        <dx:SplitterContentControl runat="server">
                            <dx:ASPxGridView ID="GridFormation" runat="server" ClientInstanceName="GridFormation"
                                DataSourceID="sqlFormation" KeyFieldName="ID_Formation" Width="10px" AutoGenerateColumns="False" Theme="Office365">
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
                                                <ClientSideEvents Click="FunAddFormation" />
                                            </dx:ASPxButton>
                                        </HeaderTemplate>
                                    </dx:GridViewCommandColumn>
                                    <dx:GridViewDataColumn FieldName="Titre" />
                                    <dx:GridViewDataColumn FieldName="Duree_Heures" Caption="Nombres d'heures" />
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
                                <SettingsBehavior AllowFocusedRow="true" />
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
                                <ClientSideEvents FocusedRowChanged="function(s, e) {
                                    var formationId = s.GetRowKey(s.GetFocusedRowIndex());
                                    CallbackPanel.PerformCallback(formationId);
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
                                                <dx:LayoutGroup Caption="Nouvelle formation" GroupBoxStyle-Caption-ForeColor="Black" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="2" ClientVisible="true">
                                                    <GroupBoxStyle Caption-OffsetX="1" Caption-BackColor="#edf3f4"></GroupBoxStyle>
                                                    <Items>
                                                        <dx:LayoutItem FieldName="Titre">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxTextBox ID="ASPxTextBox1" runat="server" Width="100%" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="Description" ColumnSpan="2">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxMemo ID="ASPxMemo1" runat="server" Width="100%" Rows="3" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="Domaine">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" Width="100%">
                                                                        <Items>
                                                                            <dx:ListEditItem Text="Langues" Value="Langues" />
                                                                            <dx:ListEditItem Text="Développement" Value="Développement" />
                                                                            <dx:ListEditItem Text="Réseau" Value="Réseau" />
                                                                            <dx:ListEditItem Text="Sécurité" Value="Sécurité" />
                                                                            <dx:ListEditItem Text="Communication" Value="Communication" />
                                                                        </Items>
                                                                    </dx:ASPxComboBox>
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="Nom_Formateur">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxComboBox ID="ASPxComboBox2" runat="server" DataSourceID="sqlFormateurs"
                                                                        ValueField="Nom_Prenom" TextField="Nom_Prenom" Width="100%" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="Nom_Centre">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxComboBox ID="ASPxComboBox3" runat="server" DataSourceID="sqlCentres"
                                                                        ValueField="Nom" TextField="Nom" Width="100%" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                        <dx:LayoutItem FieldName="Duree_Heures" Caption=" Durée (heures)">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxSpinEdit ID="ASPxSpinEdit2" runat="server" MinValue="1" MaxValue="200" Width="100%" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>

                                                        <dx:LayoutItem FieldName="Cout">
                                                            <LayoutItemNestedControlCollection>
                                                                <dx:LayoutItemNestedControlContainer>
                                                                    <dx:ASPxSpinEdit ID="ASPxSpinEdit3" runat="server" MinValue="1" MaxValue="200" Width="100%" />
                                                                </dx:LayoutItemNestedControlContainer>
                                                            </LayoutItemNestedControlCollection>
                                                        </dx:LayoutItem>
                                                    </Items>

                                                </dx:LayoutGroup>



                                            </Items>
                                        </dx:ASPxFormLayout>

                                        <br />

                                        <br />

                                        <dx:ASPxGridView ID="GridEmplo" runat="server" KeyFieldName="ID_Employe"
                                            Width="100%" DataSourceID="sqlEmploye" AutoGenerateColumns="False" Theme="Office365">
                                            <Columns>

                                                <dx:GridViewDataColumn FieldName="Nom_Prenom" Caption="Nom et Prénom" />
                                                <dx:GridViewDataColumn FieldName="Libelle" Caption="Genre"/>
                                                <dx:GridViewDataColumn FieldName="Email" />
                                                <dx:GridViewDataColumn FieldName="Poste" />
                                                <dx:GridViewDataColumn FieldName="Service" />
                                                <dx:GridViewDataColumn FieldName="Nom_Manager" />
                                                <dx:GridViewDataColumn FieldName="Formation" Caption="Formations" />
                                                <dx:GridViewDataColumn FieldName="Nom" Caption="Certificats" />
                                                <dx:GridViewDataColumn FieldName="Note" />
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

        <asp:SqlDataSource ID="sqlFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formation_Select" SelectCommandType="StoredProcedure">
            <DeleteParameters>
                <asp:Parameter Name="ID_Formation" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="Titre" />
                <asp:Parameter Name="Description" />
                <asp:Parameter Name="Domaine" />
                <asp:Parameter Name="Duree_Heures" />
                <asp:Parameter Name="Cout" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="ID_Formation" />
                <asp:Parameter Name="Titre" />
                <asp:Parameter Name="Description" />
                <asp:Parameter Name="Domaine" />
                <asp:Parameter Name="Duree_Heures" />
                <asp:Parameter Name="Cout" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlEmploye" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Employe_Select_ByFormation" SelectCommandType="StoredProcedure">
            <SelectParameters>
                <asp:Parameter Name="ID_Formation" Type="Int32" DefaultValue="0" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlFormateurs" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formateur_Select" SelectCommandType="StoredProcedure" />

        <asp:SqlDataSource ID="sqlCentres" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="CentreFormation_Select" SelectCommandType="StoredProcedure" />
        <asp:SqlDataSource ID="sqlGender" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Gender_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
    </form>
</body>
</html>
