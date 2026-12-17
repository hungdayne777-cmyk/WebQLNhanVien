<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlNhanVien.aspx.cs" Inherits="WebQLNhanVien.qlNhanVien" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản Lý Nhân Viên</title>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style type="text/css">
        #form1 {
            width: 935px;
            font-weight: 700;
            height: 453px;
        }

        .auto-style1 {
            width: 931px;
            height: 207px;
        }

        .auto-style3 {
            text-align: center;
            height: 42px;
        }

        .auto-style12 {
            width: 412px;
            height: 42px;
        }

        .auto-style13 {
            width: 727px;
            height: 42px;
        }

        .auto-style14 {
            width: 357px;
            height: 42px;
        }

        .auto-style15 {
            width: 407px;
            height: 42px;
        }

        .auto-style16 {
            width: 412px;
            height: 41px;
        }

        .auto-style17 {
            width: 727px;
            height: 41px;
        }

        .auto-style18 {
            width: 357px;
            height: 41px;
        }

        .auto-style19 {
            width: 407px;
            height: 41px;
        }
    </style>
</head>
<body>
    <h1 style="text-align: center">TRANG QUẢN LÝ NHÂN VIÊN</h1>
    <hr />

    <h2>Thêm nhân viên mới</h2>

    <form id="form1" runat="server">
        <table align="center" cellpadding="5" cellspacing="0" class="auto-style1">
            <tr>
                <td class="auto-style16">Mã nhân viên</td>
                <td class="auto-style17">
                    <asp:TextBox ID="txtMaNV" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMaNV" runat="server" ControlToValidate="txtMaNV" ErrorMessage="Mã nhân viên không được để trống" Style="color: #FF0000" ValidationGroup="ThemNV">(*)</asp:RequiredFieldValidator>
                </td>
                <td class="auto-style18">Địa chỉ</td>
                <td class="auto-style19">
                    <asp:TextBox ID="txtDiachi" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDiachi" runat="server" ControlToValidate="txtDiachi" ErrorMessage="Địa chỉ hông được để trống" Style="color: #FF0000" ValidationGroup="ThemNV">(*)</asp:RequiredFieldValidator>
                </td>
                <td class="auto-style" rowspan="1">
                    <asp:ValidationSummary ID="vsLoi" runat="server" HeaderText="Danh sách lỗi" Height="16px" Style="font-style: italic; color: #FF0000" Width="147px" ValidationGroup="ThemNV" />
                </td>
            </tr>
            <tr>
                <td class="auto-style16">Họ tên</td>
                <td class="auto-style17">
                    <asp:TextBox ID="txtHoTen" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvHoTen" runat="server" ControlToValidate="txtHoTen" Display="Dynamic" ErrorMessage="Họ Tên không được để trống" Style="color: #FF0000" ValidationGroup="ThemNV">(*)</asp:RequiredFieldValidator>
                </td>
                <td class="auto-style18">Điện thoại</td>
                <td class="auto-style19">
                    <asp:TextBox ID="txtSdt" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvSdt" runat="server" ControlToValidate="txtSdt" ErrorMessage="Số điện thoại không được để trống" Style="color: #FF0000" ValidationGroup="ThemNV">(*)</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style16">Ngày sinh</td>
                <td class="auto-style17">
                    <asp:TextBox ID="txtNgaysinh" runat="server" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNgaysinh" runat="server" ControlToValidate="txtNgaysinh" ErrorMessage="Ngày sinh không được để trống" Style="color: #FF0000" ValidationGroup="ThemNV">(*)</asp:RequiredFieldValidator>
                </td>
                <td class="auto-style18">Email</td>
                <td class="auto-style19">
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" Display="Dynamic" ErrorMessage="Email không được để trống" Style="color: #FF0000" ValidationGroup="ThemNV">(*)</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="refEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email không hợp lệ" Style="color: #FF0000" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ValidationGroup="ThemNV">(*)</asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style12">Giới tính</td>
                <td class="auto-style13">
                    <asp:RadioButtonList ID="RadGT" runat="server" RepeatDirection="Horizontal" Width="129px">
                        <asp:ListItem Selected="True">Nam</asp:ListItem>
                        <asp:ListItem>Nữ</asp:ListItem>
                    </asp:RadioButtonList>
                </td>
                <td class="auto-style14">Phòng ban</td>
                <td class="auto-style15">
                    <asp:DropDownList ID="ddlphongBan" runat="server" DataSourceID="dsPhongBan" DataTextField="TenPhong" DataValueField="MaPhong">
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvPB" runat="server" ControlToValidate="ddlphongBan" ErrorMessage="Chưa chọn Phòng Ban" Style="color: #FF0000" ValidationGroup="ThemNV">(*)</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3" colspan="4">
                    <asp:Button ID="btnThemNV" runat="server" Style="font-weight: 700; color: #FFFFFF; background-color: #009933" Text="Thêm nhân viên" Width="145px" OnClick="btnThemNV_Click" ValidationGroup="ThemNV" />
                    <asp:Button ID="btnReset" runat="server" CausesValidation="False" Style="font-weight: 700; color: #FFFFFF; background-color: #000066" Text="Làm Mới" Width="145px" OnClick="btnReset_Click" />
                </td>
            </tr>
        </table>
        </br>

       <h2>Danh Sách Nhân Viên:<asp:TextBox ID="txtTim" runat="server" Style="margin-left: 21px" Width="446px" Placeholder="Nhập họ tên nhân viên cần tìm..."></asp:TextBox>
           <asp:Button ID="btnTim" runat="server" Text="Tìm Kiếm" CausesValidation="False" Style="font-weight: 700; color: #FFFFFF; background-color: #3333FF" />
       </h2>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
            DataKeyNames="MaNV" DataSourceID="dsNhanVien" ForeColor="#333333" GridLines="None" Width="100%" Style="margin-right: 0px" AllowPaging="True" EmptyDataText="Không có dữ liệu" PageSize="3">
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" SortExpression="MaNV" />
                <asp:BoundField DataField="HoTen" HeaderText="Họ Tên" SortExpression="HoTen" />
                <asp:TemplateField HeaderText="Ngày Sinh">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("NgaySinh") %>' TextMode="Date"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("NgaySinh", "{0:dd/MM/yyyy}") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Giới Tính">
                    <EditItemTemplate>
                        <asp:DropDownList ID="DropDownList2" runat="server" SelectedValue='<%# Bind("GioiTinh") %>'>
                            <asp:ListItem>Nam</asp:ListItem>
                            <asp:ListItem>Nữ</asp:ListItem>
                        </asp:DropDownList>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("GioiTinh") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="DiaChi" HeaderText="Địa Chỉ" SortExpression="DiaChi" />
                <asp:BoundField DataField="DienThoai" HeaderText="Điện Thoại" SortExpression="DienThoai" />
                <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                <asp:TemplateField HeaderText="Mã Phòng">
                    <EditItemTemplate>
                        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="dsPhongBan" DataTextField="TenPhong" DataValueField="MaPhong" SelectedValue='<%# Bind("MaPhong") %>'>
                        </asp:DropDownList>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("MaPhong") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Thao Tác">
                    <EditItemTemplate>
                        <asp:Button ID="btnGhi" runat="server" CommandName="Update" Text="Ghi" Style="color: #FFFFFF; background-color: #009933" />
                        <asp:Button ID="btnKhong" runat="server" CommandName="Cancel" Text="Không" Style="font-weight: 700; color: #FFFFFF; background-color: #FF0000" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Button ID="btnSua" runat="server" CommandName="Edit" CausesValidation="False" Text="Sửa" Style="color: #FFFFFF; font-weight: 700; background-color: #009933" />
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
        <asp:SqlDataSource ID="dsNhanVien" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>"
            DeleteCommand="DELETE FROM [NhanVien] WHERE [MaNV] = @original_MaNV"
            InsertCommand="INSERT INTO [NhanVien] ([MaNV], [HoTen], [NgaySinh], [GioiTinh], [DiaChi], [DienThoai], [Email], [MaPhong]) VALUES (@MaNV, @HoTen, @NgaySinh, @GioiTinh, @DiaChi, @DienThoai, @Email, @MaPhong)" OldValuesParameterFormatString="original_{0}"
            SelectCommand="SELECT * FROM NhanVien WHERE HoTen LIKE '%' + @HoTen + '%'"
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
                <asp:ControlParameter ControlID="txtTim" ConvertEmptyStringToNull="False" Name="HoTen" PropertyName="Text" />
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
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/qlPhongBan.aspx" Target="~/qlNhanVien.aspx">Quản lý Phòng Ban</asp:HyperLink>
        <asp:SqlDataSource ID="dsPhongBan" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>" DeleteCommand="DELETE FROM [PhongBan] WHERE [MaPhong] = @MaPhong" InsertCommand="INSERT INTO [PhongBan] ([MaPhong], [TenPhong]) VALUES (@MaPhong, @TenPhong)" SelectCommand="SELECT * FROM [PhongBan]" UpdateCommand="UPDATE [PhongBan] SET [TenPhong] = @TenPhong WHERE [MaPhong] = @MaPhong">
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
        <asp:SqlDataSource ID="dsKT" runat="server" ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>" SelectCommand="SELECT * FROM [NhanVien] WHERE ([MaNV] = @MaNV)">
            <SelectParameters>
                <asp:ControlParameter ControlID="txtMaNV" Name="MaNV" PropertyName="Text" Type="String" />
            </SelectParameters>
        </asp:SqlDataSource>
        <br />
    </form>
</body>
</html>
