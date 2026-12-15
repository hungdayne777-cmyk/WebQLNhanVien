using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebQLNhanVien
{
    public partial class qlPhongBan : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlphongBan.DataBind();
                CapNhatTieuDePhong();
            }
        }

        private void CapNhatTieuDePhong()
        {
            if (ddlphongBan.SelectedItem != null)
            {
                string maPhong = ddlphongBan.SelectedValue;
                string tenPhong = ddlphongBan.SelectedItem.Text.Replace(maPhong + " - ", "");

                lblTenPhong.Text = $"{tenPhong} ({maPhong})";
            }
        }

        protected void gvPhongBan_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void ddlPhongBan_SelectedIndexChanged(object sender, EventArgs e)
        {
            CapNhatTieuDePhong();
            gvPhongBan.DataBind();
        }
    }
}
