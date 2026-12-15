<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebQLNhanVien.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
           <h1 style="text-align: center">TRANG CHỦ</h1>
            <hr />
        </div>
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/qlNhanVien.aspx" Target="~/qlNhanVien.aspx">Quản lý Nhân Viên</asp:HyperLink> <br />
        <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/qlPhongBan.aspx" Target="~/qlNhanVien.aspx">Quản lý Phòng Ban</asp:HyperLink>
    </form>
</body>
</html>
