using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.Script.Serialization;
using System.Web.UI;

public partial class Dashboard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            //LoadDomaines();
            //LoadFormations();
            LoadChart();
        }
    }

    //private void LoadDomaines()
    //{
    //    string connStr = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
    //    using (SqlConnection conn = new SqlConnection(connStr))
    //    {
    //        SqlCommand cmd = new SqlCommand("SELECT DISTINCT Domaine FROM Formation ORDER BY Domaine", conn);
    //        conn.Open();
    //        SqlDataReader reader = cmd.ExecuteReader();

    //        ddlDomaine.Items.Clear();
    //        ddlDomaine.Items.Add(new System.Web.UI.WebControls.ListItem("-- Tous --", ""));

    //        while (reader.Read())
    //        {
    //            string domaine = reader["Domaine"].ToString();
    //            ddlDomaine.Items.Add(new System.Web.UI.WebControls.ListItem(domaine, domaine));
    //        }
    //    }
    //}

    //private void LoadFormations()
    //{
    //    string domaine = ddlDomaine.SelectedValue;
    //    string connStr = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
    //    using (SqlConnection conn = new SqlConnection(connStr))
    //    {
    //        SqlCommand cmd = new SqlCommand(
    //            "SELECT ID_Formation, Titre FROM Formation WHERE (@Domaine = '' OR Domaine = @Domaine) ORDER BY Titre", conn);
    //        cmd.Parameters.AddWithValue("@Domaine", domaine);
    //        conn.Open();
    //        SqlDataReader reader = cmd.ExecuteReader();

    //        ddlFormation.Items.Clear();
    //        ddlFormation.Items.Add(new System.Web.UI.WebControls.ListItem("-- Toutes --", ""));

    //        while (reader.Read())
    //        {
    //            string titre = reader["Titre"].ToString();
    //            string id = reader["ID_Formation"].ToString();
    //            ddlFormation.Items.Add(new System.Web.UI.WebControls.ListItem(titre, id));
    //        }
    //    }
    //}
    protected void rblStat_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadChart();
    }
    protected void ddlDomaine_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadChart();
        //LoadDomaines();

    }

    protected void ddlFormation_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadChart();
        //LoadFormations();

    }

    private void LoadChart()
    {
        string selectedStat = rblStat.SelectedValue;
        //string domaine = ddlDomaine.SelectedValue;
        //string formationId = ddlFormation.SelectedValue;

        string storedProc = "";
        string label = "";
        string valueField = "";
        string chartType = "bar";

        switch (selectedStat)
        {
            case "notes":
                storedProc = "Dashboard_Select_Notes";
                label = "Moyenne des Notes";
                valueField = "MoyenneNote";
                break;
            case "participants":
                storedProc = "Dashboard_NbParticipants";
                label = "Nombre de Participants";
                valueField = "NbParticipants";
                break;
            case "cout":
                storedProc = "Dashboard_CoutParDomaine";
                label = "Coût Total";
                valueField = "TotalCout";
                chartType = "pie";
                break;
            default:
                return;
        }

        string cs = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
        DataTable dt = new DataTable();

        using (SqlConnection conn = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(storedProc, conn);
            cmd.CommandType = CommandType.StoredProcedure;

            //if (!string.IsNullOrEmpty(domaine))
            //    cmd.Parameters.AddWithValue("@Domaine", domaine);

            //if (!string.IsNullOrEmpty(formationId))
            //    cmd.Parameters.AddWithValue("@ID_Formation", formationId);

            conn.Open();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
        }

        var chartData = new
        {
            type = chartType,
            label = label,
            labels = new System.Collections.Generic.List<string>(),
            values = new System.Collections.Generic.List<object>()
        };

        foreach (DataRow row in dt.Rows)
        {
            chartData.labels.Add(row["Titre"].ToString());
            chartData.values.Add(row[valueField]);
        }

        JavaScriptSerializer js = new JavaScriptSerializer();
        HiddenChartData.Value = js.Serialize(chartData);
        ScriptManager.RegisterStartupScript(this, GetType(), "renderChart", "renderChart();", true);

    }

    public class ChartData
    {
        public List<string> labels { get; set; } = new List<string>();
        public List<double> values { get; set; } = new List<double>();
        public string type { get; set; }
        public string label { get; set; }
    }
}



//using DevExpress.DataAccess.Sql;
//using System;
//using System.Configuration;
//using System.Data;
//using System.Data.SqlClient;
//using System.Web.Script.Serialization;

//public partial class Dashboard : System.Web.UI.Page
//{
//    protected void Page_Load(object sender, EventArgs e)
//    {
//        if (!IsPostBack)
//        {
//            LoadKPIs();
//            LoadRecentFormations();
//            PrepareChartData();
//            LoadDomaines();
//            LoadFormations();
//            LoadChart();
//        }
//    }

//    private void LoadKPIs()
//    {
//        string connStr = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;

//        using (SqlConnection conn = new SqlConnection(connStr))
//        {
//            SqlCommand cmd = new SqlCommand("dbo.Dashboard_GetKPIs", conn);
//            cmd.CommandType = CommandType.StoredProcedure;

//            conn.Open();
//            SqlDataReader reader = cmd.ExecuteReader();

//            if (reader.Read())
//            {
//                lblTotalFormations.Text = reader["TotalFormations"].ToString();
//                lblNbParticipants.Text = reader["NbParticipants"].ToString();
//                lblNoteMoyenne.Text = reader["NoteMoyenne"].ToString();
//                lblCoutTotal.Text = string.Format("{0:C}", reader["CoutTotal"]);
//            }

//            conn.Close();
//        }
//    }

//    private void LoadRecentFormations()
//    {
//        string connStr = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;

//        using (SqlConnection conn = new SqlConnection(connStr))
//        {
//            SqlDataAdapter da = new SqlDataAdapter(
//    "SELECT F.Titre, FO.Nom_Prenom AS Formateur, F.Cout " +
//    "FROM Formation F " +
//    "INNER JOIN Formateur FO ON F.ID_Formateur = FO.ID_Formateur ", conn);

//            DataTable dt = new DataTable();
//            da.Fill(dt);

//            GridRecentFormations.DataSource = dt;
//            GridRecentFormations.DataBind();
//        }
//    }

//    private void PrepareChartData()
//    {
//        string connStr = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;

//        DataTable dtPie = new DataTable();
//        DataTable dtBar = new DataTable();

//        using (SqlConnection conn = new SqlConnection(connStr))
//        {
//            conn.Open();

//            // Répartition coût par domaine
//            SqlDataAdapter da1 = new SqlDataAdapter("dbo.Chart_RepartitionCoutDomaine", conn);
//            da1.SelectCommand.CommandType = CommandType.StoredProcedure;
//            da1.Fill(dtPie);

//            // Participants par mois
//            SqlDataAdapter da2 = new SqlDataAdapter("dbo.Chart_ParticipantsParMois", conn);
//            da2.SelectCommand.CommandType = CommandType.StoredProcedure;
//            da2.Fill(dtBar);

//            conn.Close();
//        }

//        // Sérialisation JSON pour Chart.js
//        var serializer = new JavaScriptSerializer();

//        var labelsPie = new System.Collections.Generic.List<string>();
//        var dataPie = new System.Collections.Generic.List<decimal>();
//        foreach (DataRow row in dtPie.Rows)
//        {
//            labelsPie.Add(row["Domaine"].ToString());
//            dataPie.Add(Convert.ToDecimal(row["TotalCout"]));
//        }

//        var labelsBar = new System.Collections.Generic.List<string>();
//        var dataBar = new System.Collections.Generic.List<int>();
//        foreach (DataRow row in dtBar.Rows)
//        {
//            //labelsBar.Add(row["Mois"].ToString());
//            dataBar.Add(Convert.ToInt32(row["NbParticipants"]));
//        }

//        // Stocker dans les champs cachés (à utiliser côté JS via Request.Form[])
//        ClientScript.RegisterStartupScript(this.GetType(), "chartData", $@"
//            window.chartData = {{
//                pie: {{
//                    labels: {serializer.Serialize(labelsPie)},
//                    data: {serializer.Serialize(dataPie)}
//                }},
//                bar: {{
//                    labels: {serializer.Serialize(labelsBar)},
//                    data: {serializer.Serialize(dataBar)}
//                }}
//            }};
//        ", true);
//    }

//    private void LoadDomaines()
//    {
//        string connStr = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
//        using (SqlConnection conn = new SqlConnection(connStr))
//        {
//            SqlCommand cmd = new SqlCommand("SELECT DISTINCT Domaine FROM Formation ORDER BY Domaine", conn);
//            conn.Open();
//            SqlDataReader reader = cmd.ExecuteReader();

//            ddlDomaine.Items.Clear();
//            ddlDomaine.Items.Add(new System.Web.UI.WebControls.ListItem("-- Tous --", ""));

//            while (reader.Read())
//            {
//                string domaine = reader["Domaine"].ToString();
//                ddlDomaine.Items.Add(new System.Web.UI.WebControls.ListItem(domaine, domaine));
//            }
//        }
//    }

//    private void LoadFormations()
//    {
//        string domaine = ddlDomaine.SelectedValue;
//        string connStr = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
//        using (SqlConnection conn = new SqlConnection(connStr))
//        {
//            SqlCommand cmd = new SqlCommand(
//                "SELECT ID_Formation, Titre FROM Formation WHERE (@Domaine = '' OR Domaine = @Domaine) ORDER BY Titre", conn);
//            cmd.Parameters.AddWithValue("@Domaine", domaine);
//            conn.Open();
//            SqlDataReader reader = cmd.ExecuteReader();

//            ddlFormation.Items.Clear();
//            ddlFormation.Items.Add(new System.Web.UI.WebControls.ListItem("-- Toutes --", ""));

//            while (reader.Read())
//            {
//                string titre = reader["Titre"].ToString();
//                string id = reader["ID_Formation"].ToString();
//                ddlFormation.Items.Add(new System.Web.UI.WebControls.ListItem(titre, id));
//            }
//        }
//    }
//    protected void rblStat_SelectedIndexChanged(object sender, EventArgs e)
//    {
//        LoadChart();
//    }
//    protected void ddlDomaine_SelectedIndexChanged(object sender, EventArgs e)
//    {
//        LoadChart();
//        LoadDomaines();

//    }

//    protected void ddlFormation_SelectedIndexChanged(object sender, EventArgs e)
//    {
//        LoadChart();
//        LoadFormations();

//    }

//    private void LoadChart()
//    {
//        string selectedStat = rblStat.SelectedValue;
//        string domaine = ddlDomaine.SelectedValue;
//        string formationId = ddlFormation.SelectedValue;

//        string storedProc = "";
//        string label = "";
//        string valueField = "";
//        string chartType = "bar";

//        switch (selectedStat)
//        {
//            case "notes":
//                storedProc = "Dashboard_Select_Notes";
//                label = "Moyenne des Notes";
//                valueField = "MoyenneNote";
//                break;
//            case "participants":
//                storedProc = "Dashboard_NbParticipants";
//                label = "Nombre de Participants";
//                valueField = "NbParticipants";
//                break;
//            case "cout":
//                storedProc = "Dashboard_CoutParDomaine";
//                label = "Coût Total";
//                valueField = "TotalCout";
//                chartType = "pie";
//                break;
//            default:
//                return;
//        }

//        string cs = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
//        DataTable dt = new DataTable();

//        using (SqlConnection conn = new SqlConnection(cs))
//        {
//            SqlCommand cmd = new SqlCommand(storedProc, conn);
//            cmd.CommandType = CommandType.StoredProcedure;

//            if (!string.IsNullOrEmpty(domaine))
//                cmd.Parameters.AddWithValue("@Domaine", domaine);

//            if (!string.IsNullOrEmpty(formationId))
//                cmd.Parameters.AddWithValue("@ID_Formation", formationId);

//            conn.Open();
//            SqlDataAdapter da = new SqlDataAdapter(cmd);
//            da.Fill(dt);
//        }

//        var chartData = new
//        {
//            type = chartType,
//            label = label,
//            labels = new System.Collections.Generic.List<string>(),
//            values = new System.Collections.Generic.List<object>()
//        };

//        foreach (DataRow row in dt.Rows)
//        {
//            chartData.labels.Add(row["Titre"].ToString());
//            chartData.values.Add(row[valueField]);
//        }

//        JavaScriptSerializer js = new JavaScriptSerializer();
//        HiddenChartData.Value = js.Serialize(chartData);
//        //ScriptManager.RegisterStartupScript(this, GetType(), "renderChart", "renderChart();", true);

//    }

//    public class ChartData
//    {
//        //public List<string> labels { get; set; } = new List<string>();
//        //public List<double> values { get; set; } = new List<double>();
//        public string type { get; set; }
//        public string label { get; set; }
//    }
//}
