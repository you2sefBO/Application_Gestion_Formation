<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Test.aspx.cs" Inherits="Test" %>


<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.3.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div id="" style="overflow: scroll; height: 660px;">


            <script type="text/javascript">

                function ShowValider() {
                    // Gridview
                    GrdPrpAdministratif.GetRowValues(GrdPrpAdministratif.GetFocusedRowIndex(), 'Id', onCallbackValue);
                }

                function onCallbackValue(value) {
                    alert(value);
                }



                //function FocDetail() {
                //    GrdPrpAdministratif.GetRowValues(GrdPrpAdministratif.GetFocusedRowIndex(), 'Id', ShowCallbackValue);

                //}

                //function ShowCallbackValue(val) {


                //    ClbckDetailIntervention.PerformCallback(val);

                //}


                function FocDetail() {
                    //alert(10);
                    ClbckDetailIntervention.PerformCallback();
                    // alert(20);
                }


                function grdAppContextMenu(s, e) {

                    var x = ASPxClientUtils.GetEventX(e.htmlEvent);
                    var y = ASPxClientUtils.GetEventY(e.htmlEvent);
                    GrdPrpAdministratif.SetFocusedRowIndex(e.index);
                    PopupGrid.ShowAtPos(x, y);


                }


                function GridMenuItemAppClick(e) {
                    if (e.item == null) return;
                    var name = e.item.name;
                    if (name == "Add") window.parent.AddFicheEvaliation();
                    if (name == "EditAP") updateAP();
                    if (name == "AccepterAP") AccepterAP();
                    if (name == "AccepterTache") AccepterTache();
                }








                function EndcallbacClt(s, e) {
                    var choix = s.cp_insertClt;
                    if (choix == "Ajouter") {

                        txtEror.SetText("Ajouter avec su ");
                        popunotifCLt.Show();


                    } else {

                        alert("Error ");
                    }

                }





            </script>
            <table width="100%">
                <tr>

                    <td>
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 16pt; font-weight: bold; text-align: left; padding-bottom: 5px;">
                            ASPxSplitter
                        </div>
                    </td>
                    <td width="50%"></td>
                </tr>
            </table>
            <dx:ASPxSplitter ID="spltitter" runat="server"
                FullscreenMode="True" Width="100%" Height="100%" Orientation="Horizontal" Theme="Office365">

                <Panes>
                    <dx:SplitterPane Name="ListBoxContainer" ShowCollapseBackwardButton="True" ShowCollapseForwardButton="True"
                        ShowSeparatorImage="True" Size="34%" MinSize="400px">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="SplitterContentControl1" runat="server">

                                <dx:ASPxGridView ID="GrdPrpAdministratif" ClientInstanceName="GrdPrpAdministratif" runat="server" AutoGenerateColumns="False" Theme="Glass"
                                    Width="100%" DataSourceID="sqlPreAdmin" KeyFieldName="Id">
                                    <ClientSideEvents FocusedRowChanged="FocDetail" ContextMenu="grdAppContextMenu" />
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
                                                    <ClientSideEvents Click="function(s,e){ GrdPrpAdministratif.AddNewRow();  }" />
                                                </dx:ASPxButton>
                                            </HeaderTemplate>
                                        </dx:GridViewCommandColumn>
                                        <dx:GridViewDataTextColumn FieldName="Id" Width="50px" VisibleIndex="0" ReadOnly="True" Visible="true">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="Description" Caption="Description" VisibleIndex="1">
                                        </dx:GridViewDataTextColumn>

                                        <dx:GridViewDataProgressBarColumn FieldName="Avancement" VisibleIndex="2" Width="300px" />
                                    </Columns>
                                    <SettingsEditing Mode="Batch"></SettingsEditing>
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
                                    <SettingsResizing ColumnResizeMode="NextColumn" />
                                    <SettingsSearchPanel Visible="false" />
                                    <SettingsBehavior AllowFocusedRow="True" EnableCustomizationWindow="true" AutoExpandAllGroups="true" />
                                    <SettingsPager Visible="True" PageSize="50">
                                        <PageSizeItemSettings ShowAllItem="True" Visible="True">
                                        </PageSizeItemSettings>
                                    </SettingsPager>
                                    <Settings ShowTitlePanel="true" ShowGroupPanel="false" ShowColumnHeaders="true" ShowFilterRow="false"
                                        VerticalScrollBarMode="Visible" VerticalScrollableHeight="550" />
                                </dx:ASPxGridView>

                                <asp:SqlDataSource ID="sqlPreAdmin" runat="server"
                                    SelectCommand="SelectPreparatifAdministratif" SelectCommandType="StoredProcedure"
                                    InsertCommand="InsertPreparatifAdministratif" InsertCommandType="StoredProcedure"
                                    ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>">
                                    <SelectParameters>
                                        <asp:Parameter Name="Id_Ap" DefaultValue="1" />
                                    </SelectParameters>

                                    <InsertParameters>
                                        <asp:Parameter Name="Description" />
                                        <asp:Parameter Name="Avancement" />
                                        <asp:Parameter Name="Id_Ap" DefaultValue="1" />
                                    </InsertParameters>
                                </asp:SqlDataSource>





                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                    <dx:SplitterPane Name="MainContainer" AutoHeight="false" ScrollBars="Vertical">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="splitMain" runat="server">


                                <dx:ASPxCallbackPanel ID="ClbckDetailIntervention" runat="server" Width="100%"
                                    ClientInstanceName="ClbckDetailIntervention" Theme="Glass" OnCallback="ClbckDetailIntervention_Callback1">
                                    <PanelCollection>
                                        <dx:PanelContent ID="PanelContent2" runat="server">
                                            <dx:ASPxFormLayout ID="FormFilters" ClientInstanceName="FormFilters" runat="server" Width="100%"
                                                ColumnCount="2" Theme="Office365">

                                                <Items>
                                                    <dx:LayoutGroup Caption="Details" ColumnSpan="2" ColumnCount="4">

                                                        <Items>
                                                            <dx:LayoutItem FieldName="lblcompanyfilter" Caption="Description" ColumnSpan="4">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox ID="txtDesc" ClientInstanceName="txtDesc" Theme="Glass" runat="server" Width="300px"></dx:ASPxTextBox>

                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="lbZone" ColumnSpan="2" Caption="Avancemanr">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxTextBox ID="txtAvan" ClientInstanceName="txtAvan" Theme="Glass" runat="server" Width="300px"></dx:ASPxTextBox>

                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="lbZone" Caption="Status">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="lbZone" Caption="Function">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="lblcompanyfilter" Caption="Etat 1">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="lbZone" Caption="Client 1">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="lbZone" ColumnSpan="3" Caption="Status 1">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem FieldName="lbZone" Caption="Function 1">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>

                                                    <dx:LayoutGroup Caption="Function">

                                                        <Items>
                                                            <dx:LayoutItem Caption="fun 1">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="fun 2">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="fun 3">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="fun 4">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption="Function">

                                                        <Items>
                                                            <dx:LayoutItem Caption="fun 1">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="fun 2">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="fun 3">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                            <dx:LayoutItem Caption="fun 4">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>
                                                        </Items>
                                                    </dx:LayoutGroup>
                                                    <dx:LayoutGroup Caption="Memo" ColumnSpan="2">

                                                        <Items>
                                                            <dx:LayoutItem ShowCaption="False">
                                                                <LayoutItemNestedControlCollection>
                                                                    <dx:LayoutItemNestedControlContainer>
                                                                        <dx:ASPxMemo ID="ASPxMemo1" ClientInstanceName="TxtDescription" runat="server" Theme="Glass" Height="120px" Width="100%"></dx:ASPxMemo>

                                                                    </dx:LayoutItemNestedControlContainer>
                                                                </LayoutItemNestedControlCollection>
                                                            </dx:LayoutItem>



                                                        </Items>
                                                    </dx:LayoutGroup>

                                                </Items>
                                            </dx:ASPxFormLayout>
                                        </dx:PanelContent>
                                    </PanelCollection>
                                </dx:ASPxCallbackPanel>




                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                </Panes>
            </dx:ASPxSplitter>
            <table width="100%">
                <tr>

                    <td>
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 16pt; font-weight: bold; text-align: left; padding-bottom: 5px;">
                            ASPxFormLayout
                        </div>
                    </td>
                    <td width="50%"></td>
                </tr>
            </table>
            <dx:ASPxFormLayout ID="FormFilter" ClientInstanceName="FormFilter" runat="server" CssClass="formLayout" Theme="Office365">
                <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
                <Items>
                    <dx:LayoutGroup Caption="Details" GroupBoxStyle-Caption-ForeColor="Black" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="4" ClientVisible="true">
                        <GroupBoxStyle Caption-OffsetX="1" Caption-BackColor="#edf3f4"></GroupBoxStyle>
                        <Items>
                            <dx:LayoutItem FieldName="lblcompanyfilter" Caption="Etat">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lbZone" Caption="Client">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lbZone" Caption="Status">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem FieldName="lbZone" Caption="Function">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>

                    <dx:LayoutGroup ShowCaption="False">

                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>

                        </Items>
                    </dx:LayoutGroup>

                </Items>
            </dx:ASPxFormLayout>

            <br />
            <br />

            <table width="100%">
                <tr>

                    <td>
                        <div style="color: #7092BE; width: 100%; font-family: Segoe UI; font-size: 16pt; font-weight: bold; text-align: left; padding-bottom: 5px;">
                            ASPx : Boite à outils
                        </div>
                    </td>
                    <td width="50%"></td>
                </tr>
            </table>


            1- ASPxComboBox :
            <br />
            ---------------------  1 ere Methode Items  ------------  
            <dx:ASPxComboBox ID="cmbEtat" ClientInstanceName="cmbEtat" runat="server" SelectedIndex="0"
                Theme="Office365"
                Width="300px">
                <Items>
                    <dx:ListEditItem Text="Tous" />
                    <dx:ListEditItem Text="Brouillon" />
                    <dx:ListEditItem Text="Approuvé" />
                    <dx:ListEditItem Text="Clôturer" />
                    <dx:ListEditItem Text="Annulée" />
                    <dx:ListEditItem Text="Test" />
                </Items>
            </dx:ASPxComboBox>
            <br />
            <br />
            ---------------------  2 eme Methode DataSourceID  ------------
            <dx:ASPxComboBox ID="cmbClient" ClientInstanceName="cmbClient" runat="server" DataSourceID="sqlClient"
                Theme="Glass" TextField="Client" ValueField="ID"
                Width="300px" IncrementalFilteringMode="Contains" DropDownStyle="DropDownList">
            </dx:ASPxComboBox>

            <asp:SqlDataSource ID="sqlClient" runat="server"
                SelectCommand="SelectClient" SelectCommandType="StoredProcedure"
                ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>"></asp:SqlDataSource>
            <br />
            <br />
            2 - ASPxTextBox 
              <dx:ASPxTextBox ID="txtTest" ClientInstanceName="txtTest" Theme="Glass" runat="server" Width="300px"></dx:ASPxTextBox>

            <br />
            <br />

            3- ASPxMemo

           <dx:ASPxMemo ID="TxtDescription" ClientInstanceName="TxtDescription" runat="server" Theme="Glass" Height="100px" Width="100%"></dx:ASPxMemo>

            <br />
            <br />
            4- ASPxDateEdit

             <dx:ASPxDateEdit ID="dateEdit" runat="server" EditFormat="Custom" Width="300px">
                 <TimeSectionProperties>
                     <TimeEditProperties EditFormatString="hh:mm tt" />
                 </TimeSectionProperties>
                 <CalendarProperties>
                     <FastNavProperties DisplayMode="Inline" />
                 </CalendarProperties>
             </dx:ASPxDateEdit>


            5- ASPxLabel
             <br />
            <br />
            <dx:ASPxLabel ID="lbfunction" runat="server" Width="300px" Text="Mohamed Haithem Nasr" Theme="Glass"></dx:ASPxLabel>

            <br />
            <br />
            6- ASPxCheckBox
             <dx:ASPxCheckBox ID="charchive" Text="OUI" runat="server" Theme="Glass"></dx:ASPxCheckBox>

            <br />
            <br />

            7- ASPxGridView
            <dx:ASPxGridView ID="GrdDemo" ClientInstanceName="GrdDemo" runat="server" AutoGenerateColumns="False" Theme="Glass"
                Width="100%" DataSourceID="sqlDemo" KeyFieldName="Id">
                <ClientSideEvents FocusedRowChanged="FocDetail" ContextMenu="grdAppContextMenu" />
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
                                <ClientSideEvents Click="function(s,e){ GrdPrpAdministratif.AddNewRow();  }" />
                            </dx:ASPxButton>
                        </HeaderTemplate>
                    </dx:GridViewCommandColumn>
                    <dx:GridViewDataTextColumn FieldName="Id" Width="50px" VisibleIndex="0" ReadOnly="True" Visible="true">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Description" Caption="Description" VisibleIndex="1">
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataProgressBarColumn FieldName="Avancement" VisibleIndex="2" Width="300px" />
                </Columns>
                <SettingsEditing Mode="Batch"></SettingsEditing>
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
                <SettingsResizing ColumnResizeMode="NextColumn" />
                <SettingsSearchPanel Visible="false" />
                <SettingsBehavior AllowFocusedRow="True" EnableCustomizationWindow="true" AutoExpandAllGroups="true" />
                <SettingsPager Visible="True" PageSize="50">
                    <PageSizeItemSettings ShowAllItem="True" Visible="True">
                    </PageSizeItemSettings>
                </SettingsPager>
                <Settings ShowTitlePanel="true" ShowGroupPanel="false" ShowColumnHeaders="true" ShowFilterRow="false"
                    VerticalScrollBarMode="Visible" VerticalScrollableHeight="100" />
            </dx:ASPxGridView>
            <asp:SqlDataSource ID="sqlDemo" runat="server"
                SelectCommand="SelectPreparatifAdministratif" SelectCommandType="StoredProcedure"
                ConnectionString="<%$ ConnectionStrings:ErpAppConnectionString %>">
                <SelectParameters>
                    <asp:Parameter Name="Id_Ap" DefaultValue="1" />
                </SelectParameters>

            </asp:SqlDataSource>

            <br />
            <br />

            8- ASPxButton

            <br />
            <br />
            <dx:ASPxButton ID="btnPrenChaAd" runat="server" Width="300px" ClientInstanceName="btnConfirmGest" Text="ok" AutoPostBack="false">
                <Image IconID="actions_apply_16x16office2013" Width="16px"></Image>
                <ClientSideEvents Click="ShowValider" />
            </dx:ASPxButton>
            <br />
            <br />
            9- ASPxCallbackPanel


            <dx:ASPxCallbackPanel ID="ASPxCallbackPanelDemo" runat="server" Width="100%" ClientInstanceName="ASPxCallbackPanelDemo" Theme="Glass">
                <PanelCollection>
                    <dx:PanelContent ID="PanelContent1" runat="server">
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxCallbackPanel>
            <br />
            <br />



            <br />
            <br />
            10- ASPxCallback

             <dx:ASPxCallback ID="callbacClt" ClientInstanceName="callbacClt" runat="server">
                 <ClientSideEvents EndCallback="EndcallbacClt" />
             </dx:ASPxCallback>



            <br />
            <br />
            11- ASPxPageControl
            <br />
            <br />


            <dx:ASPxPageControl ID="pageControl" ClientInstanceName="pageControl" runat="server" Theme="Office365"
                Width="100%" ShowTabs="true" ActiveTabIndex="0" EnableHierarchyRecreation="true"
                CssClass="dxtcFixed dxtcAligned horizontal-center-aligned" TabAlign="Justify" EnableTabScrolling="true">


                <TabPages>
                    <dx:TabPage Name="TabInfoGeneral" Text="Informations générales">
                        <ContentCollection>
                            <dx:ContentControl runat="server" ID="ContentControl1" Width="100%">
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>
                    <dx:TabPage Name="TabInfoGeneral" Text="Function">
                        <ContentCollection>
                            <dx:ContentControl runat="server" ID="ContentControl2" Width="100%">
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:TabPage>

                </TabPages>
                <ActiveTabStyle ForeColor="#47A4EB" BorderBottom-BorderColor="#47A4EB"></ActiveTabStyle>
            </dx:ASPxPageControl>



            <br />
            <br />
            12- ASPxPopupMenu
            <br />
            <br />



            <dx:ASPxPopupMenu ID="PopupGrid" runat="server" ClientInstanceName="PopupGrid" Theme="Glass">
                <Items>

                    <dx:MenuItem Name="Add" Text="Ajouter Formation">
                        <Image IconID="iconbuilder_actions_add_svg_16x16" Width="16px" Height="16px" />
                    </dx:MenuItem>
                    <dx:MenuItem Name="EditAP" Text="Modifier Formation">
                        <Image IconID="iconbuilder_actions_edit_svg_16x16" Width="16px" Height="16px" />
                    </dx:MenuItem>
                    <dx:MenuItem Name="AccepterAP" Text="Valider Formation">
                        <Image IconID="actions_apply_16x16office2013" Width="16px" Height="16px" />
                    </dx:MenuItem>
                    <dx:MenuItem Name="AccepterTache" ClientVisible="false" Text="Valider Tache">
                        <Image IconID="actions_apply_16x16office2013" Width="16px" Height="16px" />
                    </dx:MenuItem>


                </Items>
                <ItemStyle ImageSpacing="5px" />
                <SubMenuStyle BackColor="#EDF3F4" GutterWidth="0px" SeparatorColor="#7EACB1" />
                <ClientSideEvents ItemClick="function(s, e) {GridMenuItemAppClick(e);}" />
                <SubMenuItemImage Height="7px" Width="7px" />
            </dx:ASPxPopupMenu>


            <br />
            <br />
            13- ASPxMenu
            <br />
            <br />


            <dx:ASPxMenu ID="ASPxMenuAction" runat="server" EnableTheming="True" Theme="Glass" AutoPostBack="false" Width="300px" ItemAutoWidth="false">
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
                                <Image IconID="actions_cancel_16x16office2013"  ></Image>
                            </dx:MenuItem>
                        </Items>
                    </dx:MenuItem>
                </Items>
            </dx:ASPxMenu>



            <br />
            <br />
            14- ASPxPopupControl
            <br />
            <br />

            <dx:ASPxPopupControl ID="popunotifCLt" ClientInstanceName="popunotifCLt" ShowCloseButton="true" ShowHeader="true" HeaderText="Information"
                Width="400px" PopupVerticalAlign="WindowCenter" PopupHorizontalAlign="WindowCenter"
                runat="server" Theme="Aqua">


                <ContentCollection>
                    <dx:PopupControlContentControl>
                        <table width="100%">
                            <tr>
                                <td align="center">
                                    <dx:ASPxLabel ID="txtEror" ClientInstanceName="txtEror" ForeColor="Maroon" Font-Bold="true" runat="server"></dx:ASPxLabel>
                                    <br />
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <dx:ASPxButton ID="btnok" runat="server" Width="100px" ClientInstanceName="btnok" Text="OK" Theme="Glass" AutoPostBack="false">
                                        <Image Url="~/Image/close.png" Width="20px"></Image>
                                        <ClientSideEvents Click="function(s, e) {
                                            popunotifCLt.Hide();
                                            parent.window.popupWind.Hide(); }" />
                                    </dx:ASPxButton>
                                </td>
                            </tr>
                        </table>
                    </dx:PopupControlContentControl>
                </ContentCollection>



            </dx:ASPxPopupControl>





        </div>





    </form>
</body>
</html>
