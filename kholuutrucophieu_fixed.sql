USE [master]
GO
/****** Object:  Database [KhoLuuTruCoPhieuSQL]    Script Date: 2/12/2026 9:53:44 AM ******/
CREATE DATABASE [KhoLuuTruCoPhieuSQL]
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET COMPATIBILITY_LEVEL = 170
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [KhoLuuTruCoPhieuSQL].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET ARITHABORT OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET  ENABLE_BROKER 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET  MULTI_USER 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET DB_CHAINING OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET OPTIMIZED_LOCKING = OFF 
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET QUERY_STORE = ON
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [KhoLuuTruCoPhieuSQL]
GO
/****** Object:  Table [dbo].[DanhMucSoHuu]    Script Date: 2/12/2026 9:53:44 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DanhMucSoHuu](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TenDangNhap] [varchar](50) NOT NULL,
	[MaCK] [varchar](10) NOT NULL,
	[SoLuong] [int] NOT NULL,
	[GiaVonTB] [decimal](18, 2) NOT NULL,
	[TongGiaMua] [decimal](18, 2) NOT NULL,
	[GiaLucMua] [decimal](18, 2) NOT NULL,
 CONSTRAINT [PK__DanhMucS__3214EC0780857F0E] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DanhSachMaCK]    Script Date: 2/12/2026 9:53:44 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DanhSachMaCK](
	[MaCK] [varchar](10) NOT NULL,
	[TenCongTy] [nvarchar](200) NULL,
	[SanGiaoDich] [varchar](10) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaCK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[KhoLuuTruCoPhieuSQL]    Script Date: 2/12/2026 9:53:44 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[KhoLuuTruCoPhieuSQL](
	[MaCK] [varchar](10) NOT NULL,
	[GiaThamChieu] [decimal](18, 2) NULL,
	[GiaTran] [decimal](18, 2) NULL,
	[GiaSan] [decimal](18, 2) NULL,
	[GiaKhop] [decimal](18, 2) NULL,
	[KhoiLuongKhop] [bigint] NULL,
	[ThayDoi] [decimal](18, 2) NULL,
	[PhanTramThayDoi] [decimal](18, 2) NULL,
	[ThoiGianCapNhat] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[MaCK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LichSuGiaoDich]    Script Date: 2/12/2026 9:53:44 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LichSuGiaoDich](
	[MaGiaoDich] [bigint] IDENTITY(1,1) NOT NULL,
	[TenDangNhap] [varchar](50) NOT NULL,
	[MaCK] [varchar](10) NOT NULL,
	[LoaiLenh] [varchar](4) NOT NULL,
	[SoLuong] [int] NOT NULL,
	[Gia] [decimal](18, 2) NOT NULL,
	[TongTien] [decimal](18, 2) NOT NULL,
	[NgayGiaoDich] [datetime2](7) NOT NULL,
	[LaiLo] [decimal](18, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[MaGiaoDich] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TaiKhoan]    Script Date: 2/12/2026 9:53:44 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TaiKhoan](
	[TenDangNhap] [varchar](50) NOT NULL,
	[MatKhau] [varchar](max) NULL,
	[SoDuTienMat] [decimal](18, 2) NULL,
	[VonDauTuBanDau] [decimal](18, 2) NULL,
	[ThoiHanDauTu] [int] NULL,
	[NgayBatDauDauTu] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[TenDangNhap] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[DanhMucSoHuu] ON 

INSERT [dbo].[DanhMucSoHuu] ([Id], [TenDangNhap], [MaCK], [SoLuong], [GiaVonTB], [TongGiaMua], [GiaLucMua]) VALUES (2, N'test', N'FPT', 80, CAST(46.87 AS Decimal(18, 2)), CAST(374960.00 AS Decimal(18, 2)), CAST(46.87 AS Decimal(18, 2)))
INSERT [dbo].[DanhMucSoHuu] ([Id], [TenDangNhap], [MaCK], [SoLuong], [GiaVonTB], [TongGiaMua], [GiaLucMua]) VALUES (4, N'test', N'VIC', 100, CAST(245.70 AS Decimal(18, 2)), CAST(2457000.00 AS Decimal(18, 2)), CAST(245.70 AS Decimal(18, 2)))
INSERT [dbo].[DanhMucSoHuu] ([Id], [TenDangNhap], [MaCK], [SoLuong], [GiaVonTB], [TongGiaMua], [GiaLucMua]) VALUES (5, N'hello', N'FPT', 1000, CAST(46.85 AS Decimal(18, 2)), CAST(4685000.00 AS Decimal(18, 2)), CAST(46.85 AS Decimal(18, 2)))
INSERT [dbo].[DanhMucSoHuu] ([Id], [TenDangNhap], [MaCK], [SoLuong], [GiaVonTB], [TongGiaMua], [GiaLucMua]) VALUES (6, N'hello', N'VIC', 1000, CAST(245.70 AS Decimal(18, 2)), CAST(24570000.00 AS Decimal(18, 2)), CAST(245.70 AS Decimal(18, 2)))
INSERT [dbo].[DanhMucSoHuu] ([Id], [TenDangNhap], [MaCK], [SoLuong], [GiaVonTB], [TongGiaMua], [GiaLucMua]) VALUES (9, N'test1', N'VHM', 101, CAST(59.70 AS Decimal(18, 2)), CAST(602970.00 AS Decimal(18, 2)), CAST(59.70 AS Decimal(18, 2)))
INSERT [dbo].[DanhMucSoHuu] ([Id], [TenDangNhap], [MaCK], [SoLuong], [GiaVonTB], [TongGiaMua], [GiaLucMua]) VALUES (11, N'test1', N'VIC', 300, CAST(238.00 AS Decimal(18, 2)), CAST(7140000.00 AS Decimal(18, 2)), CAST(238.00 AS Decimal(18, 2)))
SET IDENTITY_INSERT [dbo].[DanhMucSoHuu] OFF
GO
INSERT [dbo].[DanhSachMaCK] ([MaCK], [TenCongTy], [SanGiaoDich]) VALUES (N'FPT', N'Công ty Cổ phần FPT', N'HOSE')
INSERT [dbo].[DanhSachMaCK] ([MaCK], [TenCongTy], [SanGiaoDich]) VALUES (N'MBB', N'Ngân hàng TMCP Quân Đội', N'HOSE')
INSERT [dbo].[DanhSachMaCK] ([MaCK], [TenCongTy], [SanGiaoDich]) VALUES (N'VHM', N'Công ty Cổ phần Vinhomes', N'HOSE')
INSERT [dbo].[DanhSachMaCK] ([MaCK], [TenCongTy], [SanGiaoDich]) VALUES (N'VIC', N'Tập đoàn Vingroup', N'HOSE')
GO
INSERT [dbo].[KhoLuuTruCoPhieuSQL] ([MaCK], [GiaThamChieu], [GiaTran], [GiaSan], [GiaKhop], [KhoiLuongKhop], [ThayDoi], [PhanTramThayDoi], [ThoiGianCapNhat]) VALUES (N'FPT', CAST(90.00 AS Decimal(18, 2)), CAST(96.30 AS Decimal(18, 2)), CAST(83.70 AS Decimal(18, 2)), CAST(45.40 AS Decimal(18, 2)), 0, CAST(-0.20 AS Decimal(18, 2)), CAST(-0.44 AS Decimal(18, 2)), CAST(N'2026-12-02T09:20:02.800' AS DateTime))
INSERT [dbo].[KhoLuuTruCoPhieuSQL] ([MaCK], [GiaThamChieu], [GiaTran], [GiaSan], [GiaKhop], [KhoiLuongKhop], [ThayDoi], [PhanTramThayDoi], [ThoiGianCapNhat]) VALUES (N'MBB', CAST(24.00 AS Decimal(18, 2)), CAST(25.60 AS Decimal(18, 2)), CAST(22.40 AS Decimal(18, 2)), CAST(18.55 AS Decimal(18, 2)), 0, CAST(-0.15 AS Decimal(18, 2)), CAST(-0.80 AS Decimal(18, 2)), CAST(N'2026-12-02T09:20:02.860' AS DateTime))
INSERT [dbo].[KhoLuuTruCoPhieuSQL] ([MaCK], [GiaThamChieu], [GiaTran], [GiaSan], [GiaKhop], [KhoiLuongKhop], [ThayDoi], [PhanTramThayDoi], [ThoiGianCapNhat]) VALUES (N'VHM', CAST(42.50 AS Decimal(18, 2)), CAST(45.40 AS Decimal(18, 2)), CAST(39.60 AS Decimal(18, 2)), CAST(59.00 AS Decimal(18, 2)), 0, CAST(0.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), CAST(N'2026-12-02T09:20:02.913' AS DateTime))
INSERT [dbo].[KhoLuuTruCoPhieuSQL] ([MaCK], [GiaThamChieu], [GiaTran], [GiaSan], [GiaKhop], [KhoiLuongKhop], [ThayDoi], [PhanTramThayDoi], [ThoiGianCapNhat]) VALUES (N'VIC', CAST(40.00 AS Decimal(18, 2)), CAST(42.80 AS Decimal(18, 2)), CAST(37.20 AS Decimal(18, 2)), CAST(237.80 AS Decimal(18, 2)), 0, CAST(0.80 AS Decimal(18, 2)), CAST(0.34 AS Decimal(18, 2)), CAST(N'2026-12-02T09:20:02.967' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[LichSuGiaoDich] ON 

INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (1, N'test', N'FPT', N'BUY', 100, CAST(46.87 AS Decimal(18, 2)), CAST(468700.00 AS Decimal(18, 2)), CAST(N'2026-11-24T16:10:41.0312954' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (2, N'test', N'VHM', N'BUY', 1000, CAST(61.62 AS Decimal(18, 2)), CAST(6162000.00 AS Decimal(18, 2)), CAST(N'2026-11-24T16:13:08.3970361' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (3, N'test', N'VHM', N'SELL', 100, CAST(61.50 AS Decimal(18, 2)), CAST(615000.00 AS Decimal(18, 2)), CAST(N'2026-11-24T16:39:35.5435122' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (4, N'test', N'FPT', N'SELL', 20, CAST(46.85 AS Decimal(18, 2)), CAST(93700.00 AS Decimal(18, 2)), CAST(N'2026-11-24T17:46:57.2962531' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (5, N'test', N'VIC', N'BUY', 100, CAST(245.70 AS Decimal(18, 2)), CAST(2457000.00 AS Decimal(18, 2)), CAST(N'2026-11-24T18:48:12.0278566' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (6, N'hello', N'FPT', N'BUY', 1000, CAST(46.85 AS Decimal(18, 2)), CAST(4685000.00 AS Decimal(18, 2)), CAST(N'2026-11-24T19:04:18.7037875' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (7, N'hello', N'VIC', N'BUY', 1000, CAST(245.70 AS Decimal(18, 2)), CAST(24570000.00 AS Decimal(18, 2)), CAST(N'2026-11-24T19:04:24.4347925' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (8, N'test1', N'VIC', N'BUY', 100, CAST(239.40 AS Decimal(18, 2)), CAST(2394000.00 AS Decimal(18, 2)), CAST(N'2026-11-26T13:38:19.6442363' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (9, N'test1', N'FPT', N'BUY', 100, CAST(45.70 AS Decimal(18, 2)), CAST(457000.00 AS Decimal(18, 2)), CAST(N'2026-11-26T13:38:25.4009405' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (10, N'test1', N'VHM', N'BUY', 100, CAST(59.70 AS Decimal(18, 2)), CAST(597000.00 AS Decimal(18, 2)), CAST(N'2026-11-26T13:38:29.2924605' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (11, N'test1', N'MBB', N'BUY', 100, CAST(17.75 AS Decimal(18, 2)), CAST(177500.00 AS Decimal(18, 2)), CAST(N'2026-11-26T13:38:32.7200030' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (12, N'test1', N'VHM', N'BUY', 111, CAST(59.70 AS Decimal(18, 2)), CAST(662670.00 AS Decimal(18, 2)), CAST(N'2026-11-26T13:38:38.2983976' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (13, N'test1', N'VHM', N'SELL', 110, CAST(59.90 AS Decimal(18, 2)), CAST(658900.00 AS Decimal(18, 2)), CAST(N'2026-11-26T13:48:49.4177185' AS DateTime2), CAST(2200.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (14, N'test1', N'FPT', N'SELL', 100, CAST(45.90 AS Decimal(18, 2)), CAST(459000.00 AS Decimal(18, 2)), CAST(N'2026-11-26T13:49:13.9682073' AS DateTime2), CAST(2000.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (15, N'test1', N'MBB', N'SELL', 100, CAST(17.80 AS Decimal(18, 2)), CAST(178000.00 AS Decimal(18, 2)), CAST(N'2026-11-26T16:30:17.3299183' AS DateTime2), CAST(500.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (16, N'test', N'VHM', N'SELL', 900, CAST(59.80 AS Decimal(18, 2)), CAST(5382000.00 AS Decimal(18, 2)), CAST(N'2026-11-26T16:46:22.3828376' AS DateTime2), CAST(-163800.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (17, N'test1', N'VIC', N'SELL', 100, CAST(238.00 AS Decimal(18, 2)), CAST(2380000.00 AS Decimal(18, 2)), CAST(N'2026-11-27T11:13:13.9274834' AS DateTime2), CAST(-14000.00 AS Decimal(18, 2)))
INSERT [dbo].[LichSuGiaoDich] ([MaGiaoDich], [TenDangNhap], [MaCK], [LoaiLenh], [SoLuong], [Gia], [TongTien], [NgayGiaoDich], [LaiLo]) VALUES (18, N'test1', N'VIC', N'BUY', 300, CAST(238.00 AS Decimal(18, 2)), CAST(7140000.00 AS Decimal(18, 2)), CAST(N'2026-11-27T11:38:43.1455189' AS DateTime2), CAST(0.00 AS Decimal(18, 2)))
SET IDENTITY_INSERT [dbo].[LichSuGiaoDich] OFF
GO
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'hahahaha', N'123456', CAST(1000000.00 AS Decimal(18, 2)), CAST(20000000.00 AS Decimal(18, 2)), 3, CAST(N'2026-11-23T00:00:00.000' AS DateTime))
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'hello', N'456', CAST(10745000.00 AS Decimal(18, 2)), CAST(40000000.00 AS Decimal(18, 2)), 6, CAST(N'2026-11-24T00:00:00.000' AS DateTime))
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'hhhh', N'111', CAST(1000000.00 AS Decimal(18, 2)), NULL, NULL, NULL)
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'juji', N'123', CAST(37074000.00 AS Decimal(18, 2)), CAST(50000000.00 AS Decimal(18, 2)), 6, CAST(N'2026-11-23T00:00:00.000' AS DateTime))
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'Khoi', N'111', CAST(1000000.00 AS Decimal(18, 2)), NULL, NULL, NULL)
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'KhoiKhoi', N'123', CAST(1000000.00 AS Decimal(18, 2)), NULL, NULL, NULL)
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'Minhkhoi21', N'210906', CAST(1000000.00 AS Decimal(18, 2)), NULL, NULL, NULL)
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'TaiKhoanMoi', N'99999999', CAST(50000000.00 AS Decimal(18, 2)), CAST(50000000.00 AS Decimal(18, 2)), 3, CAST(N'2026-11-23T00:00:00.000' AS DateTime))
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'test', N'123', CAST(47003000.00 AS Decimal(18, 2)), CAST(50000000.00 AS Decimal(18, 2)), 3, CAST(N'2026-11-24T00:00:00.000' AS DateTime))
INSERT [dbo].[TaiKhoan] ([TenDangNhap], [MatKhau], [SoDuTienMat], [VonDauTuBanDau], [ThoiHanDauTu], [NgayBatDauDauTu]) VALUES (N'test1', N'111', CAST(22247730.00 AS Decimal(18, 2)), CAST(30000000.00 AS Decimal(18, 2)), 3, CAST(N'2026-11-26T00:00:00.000' AS DateTime))
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UX_DanhMucSoHuu_TenDangNhap_MaCK]    Script Date: 2/12/2026 9:53:44 AM ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_DanhMucSoHuu_TenDangNhap_MaCK] ON [dbo].[DanhMucSoHuu]
(
	[TenDangNhap] ASC,
	[MaCK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[DanhMucSoHuu] ADD  CONSTRAINT [DF_DanhMucSoHuu_GiaLucMua]  DEFAULT ((0)) FOR [GiaLucMua]
GO
ALTER TABLE [dbo].[KhoLuuTruCoPhieuSQL] ADD  DEFAULT (getdate()) FOR [ThoiGianCapNhat]
GO
ALTER TABLE [dbo].[LichSuGiaoDich] ADD  DEFAULT (sysdatetime()) FOR [NgayGiaoDich]
GO
ALTER TABLE [dbo].[LichSuGiaoDich] ADD  CONSTRAINT [DF_LichSuGiaoDich_LaiLo]  DEFAULT ((0)) FOR [LaiLo]
GO
ALTER TABLE [dbo].[TaiKhoan] ADD  DEFAULT ((1000000.00)) FOR [SoDuTienMat]
GO
ALTER TABLE [dbo].[DanhMucSoHuu]  WITH CHECK ADD  CONSTRAINT [FK__DanhMucSo__TenDa__534D60F1] FOREIGN KEY([TenDangNhap])
REFERENCES [dbo].[TaiKhoan] ([TenDangNhap])
GO
ALTER TABLE [dbo].[DanhMucSoHuu] CHECK CONSTRAINT [FK__DanhMucSo__TenDa__534D60F1]
GO
ALTER TABLE [dbo].[DanhMucSoHuu]  WITH CHECK ADD  CONSTRAINT [FK__DanhMucSoH__MaCK__5441852A] FOREIGN KEY([MaCK])
REFERENCES [dbo].[DanhSachMaCK] ([MaCK])
GO
ALTER TABLE [dbo].[DanhMucSoHuu] CHECK CONSTRAINT [FK__DanhMucSoH__MaCK__5441852A]
GO
ALTER TABLE [dbo].[KhoLuuTruCoPhieuSQL]  WITH CHECK ADD FOREIGN KEY([MaCK])
REFERENCES [dbo].[DanhSachMaCK] ([MaCK])
GO
ALTER TABLE [dbo].[LichSuGiaoDich]  WITH CHECK ADD  CONSTRAINT [FK_LichSu_TaiKhoan] FOREIGN KEY([TenDangNhap])
REFERENCES [dbo].[TaiKhoan] ([TenDangNhap])
GO
ALTER TABLE [dbo].[LichSuGiaoDich] CHECK CONSTRAINT [FK_LichSu_TaiKhoan]
GO
ALTER TABLE [dbo].[LichSuGiaoDich]  WITH CHECK ADD  CONSTRAINT [FK_LichSuGiaoDich_DanhSachMaCK] FOREIGN KEY([MaCK])
REFERENCES [dbo].[DanhSachMaCK] ([MaCK])
GO
ALTER TABLE [dbo].[LichSuGiaoDich] CHECK CONSTRAINT [FK_LichSuGiaoDich_DanhSachMaCK]
GO
ALTER TABLE [dbo].[LichSuGiaoDich]  WITH CHECK ADD  CONSTRAINT [CK_LichSu_LoaiLenh] CHECK  (([LoaiLenh]='SELL' OR [LoaiLenh]='BUY'))
GO
ALTER TABLE [dbo].[LichSuGiaoDich] CHECK CONSTRAINT [CK_LichSu_LoaiLenh]
GO
ALTER TABLE [dbo].[LichSuGiaoDich]  WITH CHECK ADD  CONSTRAINT [CK_LichSu_SoLuong] CHECK  (([SoLuong]>(0)))
GO
ALTER TABLE [dbo].[LichSuGiaoDich] CHECK CONSTRAINT [CK_LichSu_SoLuong]
GO
USE [master]
GO
ALTER DATABASE [KhoLuuTruCoPhieuSQL] SET  READ_WRITE 
GO
