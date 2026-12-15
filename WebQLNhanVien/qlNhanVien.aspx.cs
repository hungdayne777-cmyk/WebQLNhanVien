using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebQLNhanVien
{
    public partial class qlNhanVien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnThemNV_Click(object sender, EventArgs e)
        {
            dsNhanVien.InsertParameters["MaNV"].DefaultValue = txtMaNV.Text;
            dsNhanVien.InsertParameters["HoTen"].DefaultValue = txtHoTen.Text;
            dsNhanVien.InsertParameters["NgaySinh"].DefaultValue = txtNgaysinh.Text;
            dsNhanVien.InsertParameters["GioiTinh"].DefaultValue = RadGT.SelectedValue;
            dsNhanVien.InsertParameters["DiaChi"].DefaultValue = txtDiachi.Text;
            dsNhanVien.InsertParameters["DienThoai"].DefaultValue = txtSdt.Text;
            dsNhanVien.InsertParameters["Email"].DefaultValue = txtEmail.Text;
            dsNhanVien.InsertParameters["MaPhong"].DefaultValue = ddlphongBan.SelectedValue;
            dsNhanVien.Insert();
            GridView1.DataBind();

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "ThemThanhCong",
                "Swal.fire({ icon: 'success', title: 'Thành công', text: 'Đã thêm nhân viên mới!' });",
                true
            );
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtHoTen.Text = "";
            txtMaNV.Text = "";
            txtDiachi.Text = "";
            txtEmail.Text = "";
            txtSdt.Text = "";
            RadGT.SelectedIndex = -1;
            txtTim.Text = "";
            GridView1.DataBind();
            return;

        }
    }
}