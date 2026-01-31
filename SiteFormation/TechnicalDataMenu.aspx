<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TechnicalDataMenu.aspx.cs" Inherits="TechnicalDataMenu" %>

<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Paramétrages</h1>
        <div>
            <script type="text/javascript">

                function PaneCollPage() {
                    var selectedItemName = nbMain.GetSelectedItem().name;
                    splitter.GetPaneByName('ContentUrlPane').SetContentUrl(selectedItemName);
                }

                function test() {
                    var selectedItemName = nbMain.GetSelectedItem().name;

                }
                function splitter_Init() {

                    var popup = window.parent;
                    popup.window['splitter'] = splitter;
                }

              </script>




            <dx:ASPxSplitter ID="splitter" ClientInstanceName="splitter" runat="server" FullscreenMode="true" Theme="Office365" Width="100%">
                <ClientSideEvents Init="splitter_Init" PaneCollapsed="PaneCollPage" PaneExpanded="PaneCollPage" />
                <Panes>
                    <dx:SplitterPane Size="400px" Collapsed="false" ShowCollapseBackwardButton="True" Name="paneMenu">
                        <ContentCollection>
                            <dx:SplitterContentControl runat="server">

                                <dx:ASPxNavBar ID="navBarSettings" ClientInstanceName="NavBar" runat="server"
                                    AllowSelectItem="True" Target="contentUrlPane" Width="100%" Theme="Office365"
                                    EnableAnimation="true">



                                    <Groups>
                                        <dx:NavBarGroup Name="navBarGrpTechnicalData" Expanded="true" Text="Donnée technique">
                                            <HeaderImage IconID="actions_viewsetting_16x16devav">
                                            </HeaderImage>
                                            <Items>
                                                <dx:NavBarItem Name="Ress" NavigateUrl="Ressources.aspx" Text="Ressources" ClientVisible="true">
                                                    <Image IconID="people_employee_32x32">
                                                    </Image>
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Budget" NavigateUrl="Budget.aspx" Text="Budget" ClientVisible="true">
                                                    <Image IconID="iconbuilder_business_money_svg_32x32">
                                                    </Image>
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Format" Text="Formations" ClientVisible="true"
                                                    NavigateUrl="Formation.aspx">
                                                    <Image IconID="functionlibrary_morefunctions_32x32" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="SuiviFormation" Text="Suivi des Formations" ClientVisible="true"
                                                    NavigateUrl="SuiviFormation.aspx">
                                                    <Image IconID="reports_preview_svg_32x32" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Session" Text="Sessions de Formation" ClientVisible="true"
                                                    NavigateUrl="SessionFormation.aspx">
                                                    <Image IconID="businessobjects_bo_appointment_svg_32x32" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="SesPart" Text="Participants aux formations" ClientVisible="true"
                                                    NavigateUrl="Session_Participants.aspx">
                                                    <Image IconID="businessobjects_bocustomer_32x32" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Centres" Text="Centres de formation" ClientVisible="true"
                                                    NavigateUrl="Centre.aspx">
                                                    <Image IconID="iconbuilder_travel_hotel_svg_32x32" Height="32px" Width="32px" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Certif" Text="Certificats" ClientVisible="true"
                                                    NavigateUrl="Certificat.aspx">
                                                    <Image IconID="xaf_actiongroup_easytestrecorder_32x32" Height="32px" Width="32px" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Demande" Text="Demandes" ClientVisible="true"
                                                    NavigateUrl="Demande.aspx">
                                                    <Image IconID="businessobjects_bo_report_svg_32x32" Height="32px" Width="32px" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Formateurs" NavigateUrl="Formateur.aspx" Text="Formateurs" ClientVisible="true">
                                                    <Image IconID="iconbuilder_security_personalid_svg_32x32">
                                                    </Image>
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Eval" Text="Evaluations" ClientVisible="true"
                                                    NavigateUrl="Evaluation.aspx">
                                                    <Image IconID="programming_forcetesting_32x32office2013" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Fonct" Text="Fonctions" ClientVisible="true"
                                                    NavigateUrl="Fonction.aspx">
                                                    <Image IconID="businessobjects_boposition2_32x32" Height="32px" Width="32px" />
                                                </dx:NavBarItem>
                                                <dx:NavBarItem Name="Serv" Text="Services" ClientVisible="true"
                                                    NavigateUrl="Service.aspx">
                                                    <Image IconID="businessobjects_bodepartment_32x32" Height="32px" Width="32px" />
                                                </dx:NavBarItem>


                                            </Items>
                                        </dx:NavBarGroup>
                                    </Groups>

                                    <LoadingPanelImage Url="~/App_Themes/Glass/Web/Loading.gif"></LoadingPanelImage>

                                </dx:ASPxNavBar>


                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                    <dx:SplitterPane Name="ContentUrlPane" ScrollBars="Auto" ContentUrlIFrameName="contentUrlPane" ContentUrl="Gender.aspx">
                        <ContentCollection>
                            <dx:SplitterContentControl ID="splContentCtrlSettings" runat="server">
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                </Panes>
            </dx:ASPxSplitter>
        </div>
    </form>
</body>
</html>
