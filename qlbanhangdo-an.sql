USE [master]
GO
/****** Object:  Database [qlbanhang]    Script Date: 17/02/2020 11:36:34 AM ******/
CREATE DATABASE [qlbanhang]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'qlbanhang', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL12.SQLEXPRESS\MSSQL\DATA\qlbanhang.mdf' , SIZE = 3264KB , MAXSIZE = UNLIMITED, FILEGROWTH = 1024KB )
 LOG ON 
( NAME = N'qlbanhang_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL12.SQLEXPRESS\MSSQL\DATA\qlbanhang_log.ldf' , SIZE = 832KB , MAXSIZE = 2048GB , FILEGROWTH = 10%)
GO
ALTER DATABASE [qlbanhang] SET COMPATIBILITY_LEVEL = 120
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [qlbanhang].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [qlbanhang] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [qlbanhang] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [qlbanhang] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [qlbanhang] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [qlbanhang] SET ARITHABORT OFF 
GO
ALTER DATABASE [qlbanhang] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [qlbanhang] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [qlbanhang] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [qlbanhang] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [qlbanhang] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [qlbanhang] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [qlbanhang] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [qlbanhang] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [qlbanhang] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [qlbanhang] SET  ENABLE_BROKER 
GO
ALTER DATABASE [qlbanhang] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [qlbanhang] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [qlbanhang] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [qlbanhang] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [qlbanhang] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [qlbanhang] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [qlbanhang] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [qlbanhang] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [qlbanhang] SET  MULTI_USER 
GO
ALTER DATABASE [qlbanhang] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [qlbanhang] SET DB_CHAINING OFF 
GO
ALTER DATABASE [qlbanhang] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [qlbanhang] SET TARGET_RECOVERY_TIME = 0 SECONDS 
GO
ALTER DATABASE [qlbanhang] SET DELAYED_DURABILITY = DISABLED 
GO
USE [qlbanhang]
GO
/****** Object:  Table [dbo].[CTHD]    Script Date: 17/02/2020 11:36:34 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CTHD](
	[MaHD] [nvarchar](5) NOT NULL,
	[MaSP] [nvarchar](4) NOT NULL,
	[Soluong] [smallint] NULL,
	[DongiaBan] [real] NULL,
	[Giamgia] [real] NULL,
 CONSTRAINT [PK_CTHD] PRIMARY KEY CLUSTERED 
(
	[MaHD] ASC,
	[MaSP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[HoaDon]    Script Date: 17/02/2020 11:36:34 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HoaDon](
	[MaHD] [nvarchar](5) NOT NULL,
	[MaKH] [nvarchar](4) NULL,
	[MaNV] [int] NULL,
	[NgayLapHD] [datetime] NOT NULL,
	[NgayGiaoHang] [datetime] NOT NULL,
 CONSTRAINT [PK_HoaDon] PRIMARY KEY CLUSTERED 
(
	[MaHD] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[KhachHang]    Script Date: 17/02/2020 11:36:34 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[KhachHang](
	[MaKH] [nvarchar](4) NOT NULL,
	[TenKH] [nvarchar](30) NULL,
	[DiaChi] [nvarchar](30) NULL,
	[DienThoai] [nvarchar](7) NULL,
	[Fax] [nvarchar](12) NULL,
	[Email] [nvarchar](50) NULL,
 CONSTRAINT [PK_KhachHang] PRIMARY KEY CLUSTERED 
(
	[MaKH] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[LoaiSP]    Script Date: 17/02/2020 11:36:34 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LoaiSP](
	[MaLoaiSP] [int] NOT NULL,
	[TenLoaiSP] [nvarchar](255) NULL,
 CONSTRAINT [PK_LoaiSP] PRIMARY KEY CLUSTERED 
(
	[MaLoaiSP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Nhanvien]    Script Date: 17/02/2020 11:36:34 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Nhanvien](
	[MaNV] [int] IDENTITY(1,1) NOT NULL,
	[HoNV] [nvarchar](50) NULL,
	[Ten] [nvarchar](50) NULL,
	[Diachi] [nvarchar](50) NULL,
	[Dienthoai] [nvarchar](50) NULL,
	
 CONSTRAINT [PK_Nhanvien] PRIMARY KEY CLUSTERED 
(
	[MaNV] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[HangHoa]    Script Date: 17/02/2020 11:36:34 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HangHoa] (
	[MaSP] [nvarchar](4) NOT NULL,
	[TenSP] [nvarchar](20) NULL,
	[Donvitinh] [nvarchar](8) NULL,
	[Dongia] [float] NULL,
	[MaLoaiSP] [int] NULL,
	[HinhSP] [nvarchar](max) NULL,
	[ngaycapnhat] [smalldatetime] Null,
	
 CONSTRAINT [PK_HangHoa] PRIMARY KEY CLUSTERED 
(
	[MaSP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD001', N'Bb12', 10, 10000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD001', N'BH01', 12, 12000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD001', N'BS01', 4, 11000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD001', N'Bs14', 100, 8000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD002', N'BS15', 4, 9000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD002', N'BT04', 10, 6000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD002', N'CC06', 2, 18000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD004', N'CH07', 2, 25000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD004', N'CH08', 3, 12000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD005', N'PC01', 100, 15000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD005', N'PL02', 25, 17000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD005', N'PS05', 32, 20000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD006', N'PS15', 50, 17000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD006', N'RC17', 9, 10000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD006', N'RC19', 5, 19000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD007', N'RN01', 10, 13000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD007', N'RN02', 8, 11000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD008', N'RX01', 7, 25000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD008', N'RX12', 6, 10000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD009', N'TS01', 30, 21000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD009', N'TS21', 20, 19000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD010', N'RX12', 5, 15000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD010', N'TS01', 5, 11000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD010', N'TS21', 10, 12000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD011', N'BH01', 10, 14000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD011', N'BS01', 21, 10000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD011', N'Bs14', 12, 13000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD012', N'PC01', 34, 14000, NULL)
INSERT [dbo].[CTHD] ([MaHD], [MaSP], [Soluong], [DongiaBan], [Giamgia]) VALUES (N'HD012', N'PL02', 20, 17000, NULL)
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD001', N'KH01', 4, CAST(N'2000-02-26 00:00:00.000' AS DateTime), CAST(N'2000-07-02 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD002', N'KH08', 7, CAST(N'2001-12-15 00:00:00.000' AS DateTime), CAST(N'2001-12-15 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD003', N'KH10', 8, CAST(N'2001-02-02 00:00:00.000' AS DateTime), CAST(N'2001-12-12 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD004', N'KH09', 7, CAST(N'2000-08-04 00:00:00.000' AS DateTime), CAST(N'2000-08-06 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD005', N'KH05', 1, CAST(N'2000-08-05 00:00:00.000' AS DateTime), CAST(N'2000-08-10 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD006', N'KH03', 15, CAST(N'2003-12-15 00:00:00.000' AS DateTime), CAST(N'2003-12-16 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD007', N'KH10', 12, CAST(N'2002-04-04 00:00:00.000' AS DateTime), CAST(N'2002-04-15 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD008', N'KH09', 1, CAST(N'2000-10-21 00:00:00.000' AS DateTime), CAST(N'2000-10-30 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD009', N'KH06', 10, CAST(N'2002-06-06 00:00:00.000' AS DateTime), CAST(N'2002-12-06 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD010', N'KH04', 9, CAST(N'2001-08-08 00:00:00.000' AS DateTime), CAST(N'2001-12-08 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD011', N'KH03', 3, CAST(N'2001-02-16 00:00:00.000' AS DateTime), CAST(N'2001-03-12 00:00:00.000' AS DateTime))
INSERT [dbo].[HoaDon] ([MaHD], [MaKH], [MaNV], [NgayLapHD], [NgayGiaoHang]) VALUES (N'HD012', N'KH08', 4, CAST(N'2002-09-09 00:00:00.000' AS DateTime), CAST(N'2002-12-09 00:00:00.000' AS DateTime))
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH01', N'ADMIN', N'120 Ha Ton Quyen', N'8171717', N'084088171717', N'hang@gmail.com')
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH02', N'Bong Hong', N'24 Ky Con', N'', N'084088800256', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH03', N'Em Anh', N'6 Ky Hoa', N'', N'084088852258', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH04', N'Ho Han', N'8 Pham van Khoe', N'8430156', N'084088430156', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH05', N'Koko Company', N'90 An Duong Vuong', N'8250102', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH06', N'Queen Cozinha', N'891 An Duong Vuong', N'', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH07', N'Quoc Cuong', N'10 Tan Da', N'8950203', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH08', N'Suoi Tra', N'2817 Minh Phung', N'8356210', N'084088356210', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH09', N'Song Trang', N'187 Lao Tu', N'9450210', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH10', N'Vinh Vien', N'45 Su Van hanh', N'', N'084088654790', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH11', N'TRần Vĩnh Viễn', N'87 Trần Hưng Đạo', N'8855464', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH12', N'Lý Văn Trung', N'123 Tân Tẩn', N'', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH13', N'Cty Minh Hằng', N'456 Công Hòa', N'', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH14', N'Cty Nghĩa Đường', N'12 Lý chính Thắng', N'9874564', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH15', N'Minh Anh', N'15/1 Hậu Giang', N'6548797', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH16', N'Trần Tùng', N'12/15 Hậu Nghĩa', N'6547898', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH17', N'Cty Vĩnh Lợi', N'1812 TRần Quang Khải', N'', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH18', N'Cty Thái Bình Dương', N'145 Nguyễn Huệ', N'6548797', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH19', N'Cty Thần Tài', N'14 Lê Lợi', N'6523154', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH20', N'Cty Trần Văn Thời', N'45 Nguyễn Thị Minh Khai', N'4561234', N'', NULL)
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH21', N'Tuan Dat', N'Q1 TP.HCM', N'0913123', N'dat28092004', N'hung@gmail.com')
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH22', N'Trần Hùng', N'Công ty TNHH Thành Lợi', N'0913123', N'0913123456', N'hung@gmail.com')
INSERT [dbo].[KhachHang] ([MaKH], [TenKH], [DiaChi], [DienThoai], [Fax], [Email]) VALUES (N'KH23', N'aaa', N'aaa', N'0913123', N'0913123456', N'hung@gmail.com')
INSERT [dbo].[LoaiSP] ([MaLoaiSP], [TenLoaiSP]) VALUES (1, N'quần')
INSERT [dbo].[LoaiSP] ([MaLoaiSP], [TenLoaiSP]) VALUES (2, N'áo')
INSERT [dbo].[LoaiSP] ([MaLoaiSP], [TenLoaiSP]) VALUES (3, N'balo')
INSERT [dbo].[LoaiSP] ([MaLoaiSP], [TenLoaiSP]) VALUES (4, N'áo khoác')
INSERT [dbo].[LoaiSP] ([MaLoaiSP], [TenLoaiSP]) VALUES (5, N'cà vạt ')
INSERT [dbo].[LoaiSP] ([MaLoaiSP], [TenLoaiSP]) VALUES (6, N'giày')
INSERT [dbo].[LoaiSP] ([MaLoaiSP], [TenLoaiSP]) VALUES (7, N'dây nịt')
SET IDENTITY_INSERT [dbo].[Nhanvien] ON 

INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (1, N'Lê văn', N'Tâm', N'45 Trần Phú', N'8663447')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (2, N'Trần thị', N'An', N'15 Nguyễn Trãi', N'')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (3, N'Tạ Thành', N'Tâm', N'20 Võ thị Sáu', N'8565666')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (4, N'Ngô Thành', N'Sơn', N'122 Trần Phú', N'')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (5, N'Lê thị', N'Thuỷ', N'25 Ngô Quyền', N'9767677')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (6, N'Nguyễn Hữu', N'An', N'12 Lê Thánh Tôn', N'')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (7, N'Thái Chí', N'An', N'97 Võ văn Tần', N'')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (8, N'Trần Văn', N'Thanh', N'25 Trần Văn Đang', N'0918158')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (9, N'Nguyễn Dũng', N'Nghi', N'65 Trần Văn Thời', N'')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (10, N'Lê Thế', N'Bảo', N'12 Lê Quý Đôn', N'')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (11, N'Lê Dũng', N'Nguyễn', N'321 Lê Lợi', N'6987456')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (12, N'Nguyễn Thị', N'Thủy', N'654 Nguyễn Huệ', N'9998745')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (13, N'Nguyễn Thu', N'Hồng', N'987 Lê Lợi', N'9874561')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (14, N'Trần Thị Thủy', N'Tiên', N'6543 Nguyễn Huệ', N'')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (15, N'Lê Thị', N'Hiền', N'654 Mai Xuân Thời', N'')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (16, N'Trần Văn', N'Thanh', N'Tân Bình', N'123456')
INSERT [dbo].[Nhanvien] ([MaNV], [HoNV], [Ten], [Diachi], [Dienthoai]) VALUES (17, N'Trần Văn', N'Thành', N'Tân Bình', N'12345')
SET IDENTITY_INSERT [dbo].[Nhanvien] OFF

INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bb12', N'áo sơ mi tay dài đen ', N'cái ', 200000 , 2, N'images/so-mi-nam-mls036-2-01_1667537139.jpg',N'20/11/2022')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'BH01', N'áo sơ mi tay ngắn đen ', N'cái ', 180000 , 2, N'images/tải xuống (6).jpg',N'03/06/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'BS02', N'áo sơ mi tay  dài xanh', N'cái ', 250000, 2, N'images/tải xuống.jpg',N'16/08/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs11', N'quần tây đen ', N'cái', 350000, 1, N'images/433f6540346a9db27f4fad90da45b810.jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs12', N'quân tây xám  ', N'cái', 350000, 1, N'images/quan_tay_nam_cong_so_vu_tuan_sl0031_f262.jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs13', N'quần tây nâu ', N'cái', 350000, 1, N'images/quần-tây-nam-màu-bò.jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs14', N'áo thun xanh ', N'cái', 150000, 2, N'images/SAN-PHAM-T9-WEB_11-scaled.jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs15', N'áo thun trắng ', N'cái', 150000, 2, N'images/06d0a6a10b56e1bc3fe1d25b1b039248.jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs16', N'áo thu xám ', N'cái', 150000, 2, N'images/861ba5ee9da65ef807b7-1655990126.jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs17', N'sơ mi tay ngắn xanh ', N'cái', 180000, 2, N'images/ao-so-mi-nam-tay-ngan3.jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs18', N'áo thun đen ', N'cái', 150000, 2, N'images/ao-thun-unisex-tay-lo-form-rong-mat-na-v1-10.jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'Bs19', N'quần short xám ', N'cái', 180000, 1, N'images/images (5).jpg',N'22/2/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'BS20', N'quần short ', N'cái ', 180000, 1 , N'Images/tải xuống (1).jpg',N'22/06/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'BT04', N'giày lefus', N'đôi ', 400000, 6, N'images/images (1).jpg',N'06/06/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'CC06', N'giày mlb ', N'đôi',500000, 6, N'images/giay-the-thao-mlb-chunky-liner-basic-bos-3asxclb3n-43gos-mau-vang-64d4980abe45f-10082023145554.jpg',N'24/01/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'CH07', N'giày thẻ thao trắng', N'đôi', 300000, 6, N'images/2ce4ea932fef9989ac8a45ba2c749151.jpg',N'13/04/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'CH08', N'áo khoác gió', N'Cái', 425000, 4, N'images/xuong-may-ao-khoac-gia-re(3).jpg',N'03/10/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'PC01', N'áo hoodie đen', N'Cái', 200000, 4, N'images/tải xuống (9).jpg',N'26/9/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'PL02', N'hoodie đỏ', N'Cái', 250000, 4, N'images/hoodie do.jpg',N'09/06/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat])VALUES (N'PS05', N'cà vạt tím ', N'cái', 100000, 5, N'Images/ca vat tim.jpg',N'03/06/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'PS15', N'cà vạt xanh ', N'cái', 100000, 5, N'images/ca vat xanh.jpg',N'03/06/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RC17', N'dây nịt nâu ', N'cái ', 200000, 7, N'images/images (9).jpg',N'30/08/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RC19', N'dây nịt đen', N'cái', 220000, 7, N'images/734370ba-fabf-0100-94a4-00189e40a615.jpg',N'10/04/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN01', N'balo LV nâu ', N'cái',1500000, 3, N'images/LV nau.jpg',N'06/06/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN02', N'balo LV Xanh  ', N'cái', 3100000, 3, N'images/LV xanh.jpg',N'03/05/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN03', N'quần jean đen  ', N'cái', 300000, 1, N'images/quan jean den.jpg',N'03/05/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN03', N'quần jean xám  ', N'cái', 300000, 1, N'images/38c74e45f67c980d94fe6dceee5b41ff.jpg',N'03/05/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN05', N'giày jordan 1 xám   ', N'cái', 3000000, 6, N'images/images (7).jpg',N'03/05/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN06', N'giày joran 1 xanh đỏ ', N'cái', 3000000, 6, N'images/0993ba7c4ba46333f0b58918d88870a2.jpg',N'03/05/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN07', N'giày vans  ', N'cái', 900000, 6, N'images/GIACN308-5.jpg',N'03/05/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN08', N'giày MLB xanh lá ', N'cái', 3500000, 6, N'images/images (6).jpg',N'03/05/2023')
INSERT [dbo].[HangHoa] ([MaSP], [TenSP], [Donvitinh], [Dongia], [MaLoaiSP], [HinhSP],[ngaycapnhat]) VALUES (N'RN09', N'giày jordan 1 high xam  ', N'cái', 4000000, 6, N'images/d1852d8a9d7a405a1d07205dc043c9b3.jpg',N'03/05/2023')

ALTER TABLE [dbo].[CTHD]  WITH CHECK ADD  CONSTRAINT [FK_CTHD_HoaDon] FOREIGN KEY([MaHD])
REFERENCES [dbo].[HoaDon] ([MaHD])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CTHD] CHECK CONSTRAINT [FK_CTHD_HoaDon]
GO
ALTER TABLE [dbo].[CTHD]  WITH CHECK ADD  CONSTRAINT [FK_CTHD_HangHoa] FOREIGN KEY([MaSP])
REFERENCES [dbo].[HangHoa] ([MaSP])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CTHD] CHECK CONSTRAINT [FK_CTHD_HangHoa]
GO
ALTER TABLE [dbo].[HoaDon]  WITH CHECK ADD  CONSTRAINT [FK_HoaDon_KhachHang] FOREIGN KEY([MaKH])
REFERENCES [dbo].[KhachHang] ([MaKH])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[HoaDon] CHECK CONSTRAINT [FK_HoaDon_KhachHang]
GO
ALTER TABLE [dbo].[HoaDon]  WITH CHECK ADD  CONSTRAINT [FK_HoaDon_Nhanvien] FOREIGN KEY([MaNV])
REFERENCES [dbo].[Nhanvien] ([MaNV])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[HoaDon] CHECK CONSTRAINT [FK_HoaDon_Nhanvien]
GO
ALTER TABLE [dbo].[HangHoa]  WITH CHECK ADD  CONSTRAINT [FK_HangHoa_LoaiSP] FOREIGN KEY([MaLoaiSP])
REFERENCES [dbo].[LoaiSP] ([MaLoaiSP])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[HangHoa] CHECK CONSTRAINT [FK_HangHoa_LoaiSP]
GO
USE [master]
GO
ALTER DATABASE [qlbanhang] SET  READ_WRITE 
GO
CREATE TABLE [dbo].[admin] (
useradmin varchar(30) primary key ,
passadmin varchar(30) not null,
Hoten nVarchar (50)
)
Insert into admin values ('admin','0913123456','aaa')
Insert into admin values ('admin','dat28092004','Tuan Dat')
Insert into admin values ('admin','084088171717','ADMIN')
