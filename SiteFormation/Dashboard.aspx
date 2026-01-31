<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="Dashboard" %>

<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard Formation</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .dashboard-title {
            font-weight: bold;
            font-size: 30px;
            margin-bottom: 10px;
        }

        .filter-section {
            margin: 10px 0;
        }

        .results-section {
            padding: 20px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Dashboard</h1>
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
        <dx:ASPxSplitter ID="SplitterDashboard" ClientInstanceName="splitter" runat="server" FullscreenMode="true" Width="100%" Orientation="Horizontal" Theme="Office365">
            <ClientSideEvents Init="splitter_Init" PaneCollapsed="PaneCollPage" PaneExpanded="PaneCollPage" />
            <Panes>
                <dx:SplitterPane runat="server" Name="Statistiques" Size="400px" Collapsed="false" ShowCollapseBackwardButton="True">
                    <ContentCollection>
                        <dx:SplitterContentControl>
                            <div style="padding: 15px;">
                                <div class="dashboard-title"></div>

                                <%--<div class="filter-section">
                                <asp:Label ID="LabelDomaine" runat="server" AssociatedControlID="ddlDomaine" Text="Domaine :" />
                                <asp:DropDownList ID="ddlDomaine" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlDomaine_SelectedIndexChanged" />
                            </div>

                            <div class="filter-section">
                                <asp:Label ID="LabelFormation" runat="server" AssociatedControlID="ddlFormation" Text="Formation :" />
                                <asp:DropDownList ID="ddlFormation" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlFormation_SelectedIndexChanged" />
                            </div>--%>


                                <div class="filter-section">
                                    <asp:Label ID="LabelType" runat="server" Text="Statistiques :" />
                                    <asp:RadioButtonList ID="rblStat" runat="server" AutoPostBack="true" OnSelectedIndexChanged="rblStat_SelectedIndexChanged">
                                        <asp:ListItem Text="Moyenne des Notes" Value="notes" />
                                        <asp:ListItem Text="Nombre de Participants" Value="participants" />
                                        <asp:ListItem Text="Coût des Formations" Value="cout" />
                                    </asp:RadioButtonList>
                                </div>
                            </div>
                        </dx:SplitterContentControl>
                    </ContentCollection>
                </dx:SplitterPane>

                <dx:SplitterPane runat="server" Name="Resultats" Size="400px">
                    <ContentCollection>
                        <dx:SplitterContentControl>
                            <div class="results-section">
                                <div class="dashboard-title">Statistiques</div>
                                <canvas id="chartCanvas" width="900" height="450"></canvas>

                                <asp:HiddenField ID="HiddenChartData" runat="server" />
                            </div>
                        </dx:SplitterContentControl>
                    </ContentCollection>
                </dx:SplitterPane>
            </Panes>
        </dx:ASPxSplitter>
    </form>

    <script>
        function renderChart() {
            var rawData = document.getElementById('<%= HiddenChartData.ClientID %>').value;
            if (!rawData) return;

            var chartData = JSON.parse(rawData);
            var ctx = document.getElementById('chartCanvas').getContext('2d');

            if (window.myChart) {
                window.myChart.destroy();
            }

            window.myChart = new Chart(ctx, {
                type: chartData.type,
                data: {
                    labels: chartData.labels,
                    datasets: [{
                        label: chartData.label,
                        data: chartData.values,
                        backgroundColor: chartData.type === 'pie'
                            ? ['#4e79a7', '#f28e2b', '#e15759', '#76b7b2', '#59a14f']
                            : 'rgba(54, 162, 235, 0.6)',
                        borderColor: chartData.type === 'pie'
                            ? ['#4e79a7', '#f28e2b', '#e15759', '#76b7b2', '#59a14f']
                            : 'rgba(54, 162, 235, 1)',
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    scales: chartData.type === 'pie' ? {} : {
                        y: { beginAtZero: true }
                    }
                }
            });
        }

        window.onload = renderChart;
    </script>
</body>
</html>
