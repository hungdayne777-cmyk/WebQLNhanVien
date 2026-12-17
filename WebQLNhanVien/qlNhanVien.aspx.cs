using System;
using System.Collections.Generic;
using System.Data;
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
            DataView dw = (DataView)dsKT.Select(DataSourceSelectArguments.Empty);
            if(dw.Count > 0)
            {
                ClientScript.RegisterStartupScript(
                   this.GetType(),
                   "TrungNhanVien",
                   "Swal.fire({ icon: 'error', title: 'Thất bại', text: 'Mã nhân viên đã tồn tại!' });",
                   true
               );
                return;
            }
            dsNhanVien.InsertParameters["MaNV"].DefaultValue = txtMaNV.Text;
            dsNhanVien.InsertParameters["HoTen"].DefaultValue = txtHoTen.Text;
            dsNhanVien.InsertParameters["NgaySinh"].DefaultValue = txtNgaysinh.Text;
            dsNhanVien.InsertParameters["GioiTinh"].DefaultValue = RadGT.SelectedValue;
            dsNhanVien.InsertParameters["DiaChi"].DefaultValue = txtDiachi.Text;
            dsNhanVien.InsertParameters["DienThoai"].DefaultValue = txtSdt.Text;
            dsNhanVien.InsertParameters["Email"].DefaultValue = txtEmail.Text;
            dsNhanVien.InsertParameters["MaPhong"].DefaultValue = ddlphongBan.SelectedValue;
           
            GridView1.DataBind();

            if (dsNhanVien.Insert()>0){
ClientScript.RegisterStartupScript(
                this.GetType(),
                "ThemThanhCong",
                "Swal.fire({ icon: 'success', title: 'Thành công', text: 'Đã thêm nhân viên mới!' });",
                true
            );
            }
            else
            {
                ClientScript.RegisterStartupScript(
                this.GetType(),
                "ThemThatBai",
                "Swal.fire({ icon: 'error', title: 'Thất bại', text: 'Thêm nhân viên thất bại!' });",
                true
            );
            }
            
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtHoTen.Text = "";
            txtMaNV.Text = "";
            txtDiachi.Text = "";
            txtEmail.Text = "";
            txtSdt.Text = "";
            RadGT.SelectedIndex = 0;
            ddlphongBan.SelectedIndex = 0;
            txtTim.Text = "";
            GridView1.DataBind();
            return;

        }

        
    }
}