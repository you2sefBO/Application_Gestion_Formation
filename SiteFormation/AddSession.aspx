<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AddSession.aspx.cs" Inherits="AddSession" %>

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

        <script type="text/javascript">

            function FunFermer() {
                window.parent.popupWind.Hide();
            }

            function FunValider() {

                GridFormation.PerformCallback()

                alert("Formulaire validé !");

                window.parent.popupWind.Hide();
            }



        </script>
        <dx:ASPxFormLayout ID="FormFilter" ClientInstanceName="FormFilter" runat="server" CssClass="formLayout" Theme="Office365">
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

                <dx:LayoutGroup ShowCaption="False">

                    <Items>
                        <dx:LayoutItem FieldName="lblcompanyfilter" ShowCaption="False" HorizontalAlign="Right">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>


                                    <table width="100%">
                                        <tr>

                                            <td style="text-align: right">
                                                <dx:ASPxButton ID="btnValider" ClientInstanceName="btnValider" Text="Valider"
                                                    runat="server" Width="100px" Theme="Office365">
                                                    <Image Url="~/Image/close.png" Width="20px"></Image>
                                                    <ClientSideEvents Click="FunValider" />
                                                </dx:ASPxButton>
                                            </td>
                                            <td width="20px"></td>
                                            <td width="100px">
                                                <dx:ASPxButton ID="btnFermer" ClientInstanceName="btnFermer" Text="Fermer"
                                                    runat="server" Width="100px" Theme="Office365">
                                                    <ClientSideEvents Click="FunFermer" />
                                                </dx:ASPxButton>


                                            </td>
                                        </tr>

                                    </table>

                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>



                    </Items>
                </dx:LayoutGroup>

            </Items>
        </dx:ASPxFormLayout>

        <asp:SqlDataSource ID="sqlSessionFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="SessionFormation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>


    </form>
</body>
</html>
