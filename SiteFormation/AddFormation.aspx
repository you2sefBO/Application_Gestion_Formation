<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AddFormation.aspx.cs" Inherits="AddFormation" %>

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
                <dx:LayoutGroup Caption="Nouvelle formation" GroupBoxStyle-Caption-ForeColor="Black" GroupBoxStyle-Caption-Font-Bold="true" ColumnCount="2" ClientVisible="true">
                    <GroupBoxStyle Caption-OffsetX="1" Caption-BackColor="#edf3f4"></GroupBoxStyle>
                    <Items>
                        <dx:LayoutItem FieldName="Titre">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxTextBox ID="txtTitre" runat="server" Width="100%" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem FieldName="Description" ColumnSpan="2">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxMemo ID="txtDescription" runat="server" Width="100%" Rows="3" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem FieldName="Domaine">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxComboBox ID="cmbDomaine" runat="server" Width="100%">
                                        <Items>
                                            <dx:ListEditItem Text="Langues" Value="1" />
                                            <dx:ListEditItem Text="Développement" Value="2" />
                                            <dx:ListEditItem Text="Réseau" Value="3" />
                                            <dx:ListEditItem Text="Sécurité" Value="4" />
                                            <dx:ListEditItem Text="Communication" Value="5" />
                                        </Items>
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem FieldName="Nom_Formateur">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxComboBox ID="cmbFormateur" runat="server" DataSourceID="sqlFormateurs"
                                        ValueField="ID_Formateur" TextField="Nom_Prenom" Width="100%" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem FieldName="Nom_Centre">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxComboBox ID="cmbCentre" runat="server" DataSourceID="sqlCentres"
                                        ValueField="ID_Centre" TextField="Nom" Width="100%" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem FieldName="Duree_Heures" Caption=" Durée (heures)">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxSpinEdit ID="spinDuree" runat="server" MinValue="1" MaxValue="200" Width="100%" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>

                        <dx:LayoutItem FieldName="Cout">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxSpinEdit ID="ASPxSpinEdit1" runat="server" MinValue="1" MaxValue="200" Width="100%" />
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


                                    <%-- <dx:ASPxButton ID="btnValider" ClientInstanceName="btnValider" Text="Valider" 
                                        runat="server" Width="100px" Theme="Office365" AutoPostBack="False" 
                                        OnCallback="btnValider_Callback">
                                        <ClientSideEvents Click="FunValider" />
                                    </dx:ASPxButton>
                                    
                                    <dx:ASPxButton ID="btnFermer" ClientInstanceName="btnFermer" Text="Fermer" runat="server" 
                                        Width="100px" Theme="Office365" AutoPostBack="False">
                                        <ClientSideEvents Click="FunFermer" />
                                    </dx:ASPxButton>--%>



                                    <table width="100%">
                                        <tr>

                                            <td style="text-align: right">
                                                <dx:ASPxButton ID="btnValider" ClientInstanceName="btnValider" Text="Valider"
                                                    runat="server" Width="100px" Theme="Office365">
                                                    <Image Url="~/Image/close.png" Width="20px"></Image>
                                                    <ClientSideEvents Click= "FunValider" />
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

        <asp:SqlDataSource ID="sqlFormateurs" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="Formateur_Select" SelectCommandType="StoredProcedure" />

        <asp:SqlDataSource ID="sqlCentres" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="CentreFormation_Select" SelectCommandType="StoredProcedure" />

        <%--<dx:LayoutGroup ShowCaption="False">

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
        </dx:ASPxFormLayout>--%>
    </form>
</body>
</html>
