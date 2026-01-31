using DevExpress.DashboardWeb;
using DevExpress.DataAccess.Web;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class SessionEmploye : System.Web.UI.Page
{
    string dashboardsPath = @"C:/ExperienceDCR/DashboardXml/";
    protected void Page_Load(object sender, EventArgs e)
    {
       
    }

    protected void CallbackPanel_Callback(object sender, CallbackEventArgsBase e)
    {
        int idSession;
        if (int.TryParse(e.Parameter, out idSession))
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT SessionFormation.ID_Session, Formation.Titre, Date_Debut, Date_Fin, Statut " +
               "FROM SessionFormation " +
               "LEFT JOIN Formation ON Formation.ID_Formation = SessionFormation.ID_Formation " +
               "WHERE SessionFormation.ID_Session = @ID_Session";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ID_Session", idSession);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    cmbFormation.Value = reader["Titre"].ToString();
                    ASPxCalendar1.Value = Convert.ToDateTime(reader["Date_Debut"]);
                    ASPxCalendar2.Value = Convert.ToDateTime(reader["Date_Fin"]);
                    ASPxComboBox1.Value = reader["Statut"].ToString();

                }

                reader.Close();
            }
            sqlEmploye.SelectParameters["ID_Session"].DefaultValue = idSession.ToString();
            GridEmploye.DataBind();
        }
    }

}