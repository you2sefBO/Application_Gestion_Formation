<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ConsulterFormation.aspx.cs" Inherits="ConsulterFormation" %>

<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dx" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Catalogue des Formations</title>

    <script type="text/javascript">

        function DemandeFormation(idFormation) {
            //popupWind.SetContentUrl("DemandeFormation.aspx?id=" + idFormation);ion;
            popupWind.SetContentUrl("DemandeFormation");
            popupWind.Show();
        }
    </script>
    <style>
        .formation-card {
            border: 1px solid #ccc;
            border-radius: 6px;
            padding: 15px;
            margin: 10px;
            width: 250px;
            display: inline-block;
            vertical-align: top;
            background-color: #f9f9f9;
            box-shadow: 2px 2px 5px rgba(0,0,0,0.1);
        }

            .formation-card h4 {
                margin: 0 0 8px 0;
                font-size: 16px;
                color: #2c3e50;
            }

            .formation-card p {
                margin: 4px 0;
                font-size: 13px;
                color: #555;
            }

            .formation-card .btn {
                margin-top: 8px;
                background: #3498db;
                color: white;
                padding: 6px 12px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }

                .formation-card .btn:hover {
                    background: #2980b9;
                }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <dx:ASPxSplitter ID="Splitter1" runat="server" Orientation="Horizontal" Width="100%" Height="800px">
            <Panes>
                <dx:SplitterPane Size="260px" ScrollBars="Auto" Name="PaneDomaines">
                    <ContentCollection>
                        <dx:SplitterContentControl runat="server">
                            <h3>Domaines</h3>
                            <asp:ListBox ID="lstDomaines" runat="server" AutoPostBack="true"
                                DataSourceID="SqlDomaines" DataTextField="Domaine" DataValueField="Domaine"
                                OnSelectedIndexChanged="lstDomaines_SelectedIndexChanged" Width="100%" />
                            <br />
                            <br />
                            <dx:ASPxButton ID="btnToutAfficher"
                                runat="server" Text="Afficher tout" Width="150px" Theme="Office365"
                                OnClick="btnToutAfficher_Click">
                            </dx:ASPxButton>
                        </dx:SplitterContentControl>
                    </ContentCollection>
                </dx:SplitterPane>


                <dx:SplitterPane Name="PaneFormations" ScrollBars="Auto" >
                    <ContentCollection>
                        <dx:SplitterContentControl runat="server">
                            <h2>Formations</h2>
                            <asp:Repeater ID="rptFormations" runat="server" DataSourceID="SqlFormations">
                                <ItemTemplate>
                                    <div class="formation-card">
                                        <h4><%# Eval("Titre") %></h4>
                                        <p><strong>Domaine :</strong> <%# Eval("Domaine") %></p>
                                        <p><strong>Durée :</strong> <%# Eval("Duree_Heures") %> h</p>
                                        <p><strong>Coût :</strong> <%# Eval("Cout") %></p>
                                        <p><strong>Formateur :</strong> <%# Eval("Nom_Formateur") %></p>
                                        <p><strong>Centre :</strong> <%# Eval("Nom_Centre") %></p>
                                        <dx:ASPxButton ID="btnDemande"
                                            runat="server" Text="Je veux participer" Width="150px" Theme="Office365"
                                            OnClick='<%# "DemandeFormation(" + Eval("ID_Formation") + "); return false;" %>' >
                                        </dx:ASPxButton>
                                        

                                        <%--<asp:Button runat="server" Text="Je veux participer" CssClass="btn-participer"
                                            OnClientClick='<%# "DemandeFormation(" + Eval("ID_Formation") + "); return false;" %>' />--%>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                            <dx:ASPxPopupControl ID="popupWind" runat="server" ClientInstanceName="popupWind"
                                Modal="true" HeaderText="Demande de formation" Width="700px" Height="500px">
                            </dx:ASPxPopupControl>
                        </dx:SplitterContentControl>
                    </ContentCollection>
                </dx:SplitterPane>
            </Panes>
        </dx:ASPxSplitter>

        <asp:SqlDataSource ID="SqlDomaines" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="SELECT DISTINCT Domaine FROM Formation WHERE ISNULL(Domaine,'') <> '' ORDER BY Domaine" />

        <asp:SqlDataSource ID="SqlFormations" runat="server"
            ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"
            SelectCommand="
                SELECT F.ID_Formation, F.Titre, F.Domaine, F.Duree_Heures, F.Cout,
                       Formateur.Nom_Prenom AS Nom_Formateur,
                       CentreFormation.Nom AS Nom_Centre
                FROM Formation F
                LEFT JOIN Formateur ON Formateur.ID_Formateur = F.ID_Formateur
                LEFT JOIN CentreFormation ON CentreFormation.ID_Centre = F.ID_Centre
                WHERE (@Domaine IS NULL OR @Domaine = '' OR F.Domaine = @Domaine)
                ORDER BY F.Titre">
            <SelectParameters>
                <asp:Parameter Name="Domaine" Type="String" DefaultValue=""/>
            </SelectParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
