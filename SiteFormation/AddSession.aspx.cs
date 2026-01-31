using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AddSession : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnValider_Callback(object sender, DevExpress.Web.CallbackEventArgs e)
    {
        string Titre = cmbFormation.Value?.ToString();
        string Date_Debut = ASPxCalendar1.ToString();
        string Date_Fin = ASPxCalendar2.ToString();
        string Statut = ASPxComboBox1.Value?.ToString();

        string connectionString = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = @"INSERT INTO SessionFormation (Titre,Date_Debut ,Date_Fin ,Statut)
                         VALUES (@Titre, @Date_Debut, @Date_Fin, @Statut)";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@Titre", Titre);
            cmd.Parameters.AddWithValue("@Date_Debut", Date_Debut);
            cmd.Parameters.AddWithValue("@Date_Fin", Date_Fin);
            cmd.Parameters.AddWithValue("@Statut", Statut);

            conn.Open();
            cmd.ExecuteNonQuery();
        }

       
    }

}