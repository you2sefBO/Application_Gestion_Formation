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

public partial class Pagehomes : System.Web.UI.Page
{
    string dashboardsPath = @"C:/ExperienceDCR/DashboardXml/";
    protected void Page_Load(object sender, EventArgs e)
    {
       
    }

    protected void CallbackPanel_Callback(object sender, CallbackEventArgsBase e)
    {
        int idFormation;
        if (int.TryParse(e.Parameter, out idFormation))
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT Formation.ID_Formation, Titre, Description, Domaine, Duree_Heures, Cout, " +
               "Formateur.Nom_Prenom AS Nom_Formateur, CentreFormation.Nom AS Nom_Centre " +
               "FROM Formation " +
               "LEFT JOIN Formateur ON Formateur.ID_Formateur = Formation.ID_Formateur " +
               "LEFT JOIN CentreFormation ON CentreFormation.ID_Centre = Formation.ID_Centre " +
               "WHERE Formation.ID_Formation = @ID"; ;
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ID", idFormation);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    ASPxTextBox1.Text = reader["Titre"].ToString();
                    ASPxMemo1.Text = reader["Description"].ToString();
                    ASPxComboBox1.Value = reader["Domaine"].ToString();
                    ASPxComboBox2.Value = reader["Nom_Formateur"].ToString();
                    ASPxComboBox3.Value = reader["Nom_Centre"].ToString();
                    ASPxSpinEdit2.Value = Convert.ToInt32(reader["Duree_Heures"]);
                    ASPxSpinEdit3.Value = Convert.ToDecimal(reader["Cout"]);
                }

                reader.Close();
            }
            sqlEmploye.SelectParameters["ID_Formation"].DefaultValue = idFormation.ToString();
            GridEmplo.DataBind();
        }
    }
}