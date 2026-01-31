using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AddFormation : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnValider_Callback(object sender, DevExpress.Web.CallbackEventArgs e)
    {

        DataLayerExperienceDataContext Layer = new DataLayerExperienceDataContext();


        var titre = txtTitre.Text;
        var description = txtDescription.Text;

        var domaine = cmbDomaine.Text;
        var formateur = Convert.ToInt32(cmbFormateur.Value);
        var centre = Convert.ToInt32(cmbCentre.Value);

        var duree = Convert.ToInt32(spinDuree.Value);
        var cout = Convert.ToDecimal(ASPxSpinEdit1.Value);




        Layer.Formation_Inser(titre, description, domaine, duree, cout, formateur, centre);
    }

}