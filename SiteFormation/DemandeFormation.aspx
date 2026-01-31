<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DemandeFormation.aspx.cs" Inherits="DemandeFormation" %>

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



        </script>
        <dx:ASPxFormLayout ID="popupInscription" ClientInstanceName="popupInscription" runat="server" CssClass="formLayout" Theme="Office365">
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
            <Items>
                <dx:LayoutGroup Caption="Demande d'inscription à une formation" GroupBoxStyle-Caption-ForeColor="Black"
                    GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="2" ClientVisible="true">
                    <GroupBoxStyle Caption-OffsetX="1" Caption-BackColor="#edf3f4"></GroupBoxStyle>
                    <Items>
                        <dx:LayoutItem Caption="Employé">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxComboBox ID="ddlEmploye" runat="server" Width="100%"
                                        DataSourceID="sqlEmploye" ValueField="ID_Employe" TextField="Nom_Prenom"
                                        ValueType="System.Int32">
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>

                        <dx:LayoutItem Caption="Formation choisie">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxComboBox ID="ddlFormation" runat="server" Width="100%"
                                        DataSourceID="sqlFormation" ValueField="ID_Formation" TextField="Titre"
                                        ValueType="System.Int32" AutoPostBack="true" 
                                        OnSelectedIndexChanged="comboFormation_SelectedIndexChanged">
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>

                        <dx:LayoutItem Caption="Date Session souhaité">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxComboBox ID="ddlSession" runat="server" Width="100%"
                                        DataSourceID="sqlSession" ValueField="ID_Session" TextField="Date_Debut"
                                        ValueType="System.Int32">
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>

                        <dx:LayoutItem Caption="Priorite">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxComboBox ID="ddlPriorite" runat="server" Width="100%">
                                        <Items>
                                            <dx:ListEditItem Text="Élevé" Value="Élevé" />
                                            <dx:ListEditItem Text="Moyenne" Value="Moyenne" />
                                            <dx:ListEditItem Text="Faible" Value="Faible" />
                                        </Items>
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>

                        <dx:LayoutItem Caption="Message">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxMemo ID="txtMessage" runat="server" Width="100%" Rows="4" />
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
                                                <dx:ASPxButton ID="btnEnvoyerDemande"
                                                    ClientInstanceName="btnEnvoyerDemande" Text="Envoyer la demande"
                                                    runat="server" Width="100px" Theme="Office365"
                                                    OnClick="btnEnvoyerDemande_Click">
                                                </dx:ASPxButton>
                                            </td>
                                            <td width="20px"></td>
                                            <td width="100px">
                                                <dx:ASPxButton ID="btnFermer" ClientInstanceName="btnFermer" Text="Fermer"
                                                    runat="server" Width="100px" Theme="Office365">
                                                    <Image Url="~/Image/close.png" Width="20px"></Image>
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
        <asp:SqlDataSource ID="sqlEmploye" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Employe_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

        <asp:SqlDataSource ID="sqlFormation" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formation_Select" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

        <asp:HiddenField ID="HiddenFieldFormationID" runat="server" />
        <asp:SqlDataSource ID="sqlSession" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="SELECT 
               s.ID_Session, 
               s.Date_Debut 
           FROM SessionFormation s
           WHERE s.ID_Formation = @ID_Formation
             AND s.Date_Debut &gt;= GETDATE()
             AND s.NbPlaces &gt; (SELECT COUNT(*) 
                                 FROM Session_Participants sp 
                                 WHERE sp.ID_Session = s.ID_Session)
           ORDER BY s.Date_Debut ASC">
            <SelectParameters>
                <asp:ControlParameter Name="ID_Formation" ControlID="HiddenFieldFormationID" PropertyName="Value" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
