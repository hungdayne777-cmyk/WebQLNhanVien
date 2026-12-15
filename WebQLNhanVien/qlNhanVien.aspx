<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlNhanVien.aspx.cs" Inherits="WebQLNhanVien.qlNhanVien" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        #form1 {
            width: 727px;
            font-weight: 700;
        }
    </style>
</head>
<body>
    <h1 style="text-align: center">TRANG QUẢN LÝ NHÂN VIÊN</h1> 
    <hr />
    <form id="form1" runat="server">
        Danh Sách Nhân Viên:<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" 
            DataKeyNames="MaNV" DataSourceID="dsNhanVien" ForeColor="#333333" GridLines="None" Width="99%" style="margin-right: 0px" AllowPaging="True" EmptyDataText="Không có dữ liệu" PageSize="3">
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" SortExpression="MaNV" />
                <asp:BoundField DataField="HoTen" HeaderText="Họ Tên" SortExpression="HoTen" />
                <asp:BoundField DataField="NgaySinh" DataFormatString="{0: dd/MM/yyyy}" HeaderText="Ngày Sinh" SortExpression="NgaySinh" />
                <asp:BoundField DataField="GioiTinh" HeaderText="Giới Tính" SortExpression="GioiTinh" />
                <asp:BoundField DataField="DiaChi" HeaderText="Địa Chỉ" SortExpression="DiaChi" />
                <asp:BoundField DataField="DienThoai" HeaderText="Số điện thoại" SortExpression="DienThoai" />
                <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                <asp:BoundField DataField="MaPhong" HeaderText="Mã Phòng" SortExpression="MaPhong" />
                <asp:CommandField CancelText="Không"  EditText="Sửa" HeaderText="Thao Tác" InsertText="Thêm" ShowEditButton="True" ShowHeader="True" UpdateText="Ghi" />
                <asp:TemplateField HeaderText="Xoá">
                    <ItemTemplate>
                        <asp:Button ID="Button1" runat="server" CommandName="Delete" OnClientClick="return confirm('Bạn có chắc muốn xoá ?')" Text="Xoá" />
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
        <asp:SqlDataSource ID="dsNhanVien" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>" DeleteCommand="DELETE FROM [NhanVien] WHERE [MaNV] = @original_MaNV" InsertCommand="INSERT INTO [NhanVien] ([MaNV], [HoTen], [NgaySinh], [GioiTinh], [DiaChi], [DienThoai], [Email], [MaPhong]) VALUES (@MaNV, @HoTen, @NgaySinh, @GioiTinh, @DiaChi, @DienThoai, @Email, @MaPhong)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [NhanVien]" UpdateCommand="UPDATE [NhanVien] SET [HoTen] = @HoTen, [NgaySinh] = @NgaySinh, [GioiTinh] = @GioiTinh, [DiaChi] = @DiaChi, [DienThoai] = @DienThoai, [Email] = @Email, [MaPhong] = @MaPhong WHERE [MaNV] = @original_MaNV">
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
    </form>
</body>
</html>
