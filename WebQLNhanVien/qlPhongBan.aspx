<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlPhongBan.aspx.cs" Inherits="WebQLNhanVien.qlPhongBan" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản Lý Phòng Ban</title>
    <style type="text/css">
        .auto-style1 {
            width: 753px;
            height: 47px;
        }
        .auto-style14 {
            width: 109px;
            height: 42px;
            font-weight: 700;
            text-align: left;
        }
        .auto-style15 {
            width: 407px;
            height: 42px;
        }
        .auto-style16 {
            width: 100%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1 style="text-align: center">TRANG QUẢN LÝ PHÒNG BAN</h1>
        <hr />

        <h2>Chọn phòng ban để xem nhân viên</h2>

        <table align="left" cellpadding="2" cellspacing="0" class="auto-style1">
            <tr>
                <td class="auto-style14">Phòng ban:</td>
                <td class="auto-style15">
                    <asp:DropDownList ID="ddlphongBan" runat="server" DataSourceID="dsPhongBan"
                        DataTextField="TenPhongDayDu" DataValueField="MaPhong"
                        AutoPostBack="True" OnSelectedIndexChanged="ddlPhongBan_SelectedIndexChanged"
                        Width="80%">
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvPB" runat="server" ControlToValidate="ddlphongBan"
                        ErrorMessage="Chưa chọn Phòng Ban" Style="color: #FF0000">(*)</asp:RequiredFieldValidator>
                </td>
            </tr>
        </table>
        <br />

        <div>
            <br />
            <table align="center" cellspacing="0" class="auto-style16">
                <tr>
                    <td>
                        <strong>Danh sách nhân viên của phòng ban:</strong>
                        <asp:Label ID="lblTenPhong" runat="server" Text="" Style="font-weight: 700; color: #FF0000"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>

        <asp:GridView ID="gvPhongBan" runat="server" AutoGenerateColumns="False" CellPadding="4"
            DataKeyNames="MaNV" DataSourceID="dsNhanVien" ForeColor="#333333" GridLines="None"
            Width="78%" Style="margin-right: 0px" AllowPaging="True" EmptyDataText="Không có dữ liệu"
            PageSize="3" OnSelectedIndexChanged="gvPhongBan_SelectedIndexChanged">
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" SortExpression="MaNV" />
                <asp:BoundField DataField="HoTen" HeaderText="Họ Tên" SortExpression="HoTen" />
                <asp:BoundField DataField="NgaySinh" HeaderText="Ngày Sinh" SortExpression="NgaySinh" DataFormatString="{0:dd/MM/yyyy}" />
                <asp:BoundField DataField="GioiTinh" HeaderText="Giới Tính" SortExpression="GioiTinh" />
                <asp:BoundField DataField="DiaChi" HeaderText="Địa Chỉ" SortExpression="DiaChi" />
                <asp:BoundField DataField="DienThoai" HeaderText="Điện Thoại" SortExpression="DienThoai" />
                <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                <asp:BoundField DataField="MaPhong" HeaderText="Mã Phòng" SortExpression="MaPhong" />
                <asp:TemplateField HeaderText="Thao Tác">
                    <EditItemTemplate>
                        <asp:Button ID="btnGhi" runat="server" CommandName="Update" Text="Ghi" Style="color: #FFFFFF; background-color: #009933" />
                        <asp:Button ID="btnKhong" runat="server" CommandName="Cancel" Text="Không" Style="font-weight: 700; color: #FFFFFF; background-color: #FF0000" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Button ID="btnSua" runat="server" CommandName="Edit" Text="Sửa" Style="color: #FFFFFF; font-weight: 700; background-color: #009933" />
                        <asp:Button ID="btnXoa" runat="server" CommandName="Delete" CausesValidation="False" OnClientClick="return confirm('Bạn có chắc muốn xoá ?')" Text="Xoá" Style="font-weight: 700; color: #FFFFFF; background-color: #FF0000" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
            <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
            <SortedAscendingCellStyle BackColor="#FDF5AC" />
            <SortedAscendingHeaderStyle BackColor="#4D0000" />
            <SortedDescendingCellStyle BackColor="#FCF6C0" />
            <SortedDescendingHeaderStyle BackColor="#820000" />
        </asp:GridView>

        <asp:SqlDataSource ID="dsNhanVien" runat="server"
            ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
            DeleteCommand="DELETE FROM [NhanVien] WHERE [MaNV] = @original_MaNV"
            InsertCommand="INSERT INTO [NhanVien] ([MaNV], [HoTen], [NgaySinh], [GioiTinh], [DiaChi], [DienThoai], [Email], [MaPhong]) VALUES (@MaNV, @HoTen, @NgaySinh, @GioiTinh, @DiaChi, @DienThoai, @Email, @MaPhong)"
            OldValuesParameterFormatString="original_{0}"
            SelectCommand="SELECT MaNV, HoTen, NgaySinh, GioiTinh, DiaChi, DienThoai, Email, MaPhong FROM NhanVien WHERE MaPhong = @MaPhong"
            UpdateCommand="UPDATE [NhanVien] SET [HoTen] = @HoTen, [NgaySinh] = @NgaySinh, [GioiTinh] = @GioiTinh, [DiaChi] = @DiaChi, [DienThoai] = @DienThoai, [Email] = @Email, [MaPhong] = @MaPhong WHERE [MaNV] = @original_MaNV">
            <DeleteParameters>
                <asp:Parameter Name="original_MaNV" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="MaNV" Type="String" />
                <asp:Parameter Name="HoTen" Type="String" />
                <asp:Parameter DbType="Date" Name="NgaySinh" />
                <asp:Parameter Name="GioiTinh" Type="String" />
                <asp:Parameter Name="DiaChi" Type="String" />
                <asp:Parameter Name="DienThoai" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="MaPhong" Type="String" />
            </InsertParameters>
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlphongBan" Name="MaPhong" PropertyName="SelectedValue" />
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="HoTen" Type="String" />
                <asp:Parameter DbType="Date" Name="NgaySinh" />
                <asp:Parameter Name="GioiTinh" Type="String" />
                <asp:Parameter Name="DiaChi" Type="String" />
                <asp:Parameter Name="DienThoai" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="MaPhong" Type="String" />
                <asp:Parameter Name="original_MaNV" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Default.aspx">Trang Chủ</asp:HyperLink>
        <br />
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/qlNhanVien.aspx">Quản lý Nhân Viên</asp:HyperLink>
        <br />

        <asp:SqlDataSource ID="dsPhongBan" runat="server"
            ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
            DeleteCommand="DELETE FROM [PhongBan] WHERE [MaPhong] = @MaPhong"
            InsertCommand="INSERT INTO [PhongBan] ([MaPhong], [TenPhong]) VALUES (@MaPhong, @TenPhong)"
            SelectCommand="SELECT MaPhong, MaPhong + N' - ' + TenPhong AS TenPhongDayDu FROM PhongBan"
            UpdateCommand="UPDATE [PhongBan] SET [TenPhong] = @TenPhong WHERE [MaPhong] = @MaPhong">
            <DeleteParameters>
                <asp:Parameter Name="MaPhong" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="MaPhong" Type="String" />
                <asp:Parameter Name="TenPhong" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="TenPhong" Type="String" />
                <asp:Parameter Name="MaPhong" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
