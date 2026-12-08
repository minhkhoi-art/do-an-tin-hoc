using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace đồ_án_tin_học_1
{
    internal class KhoLuuTruSQL
    {
        public readonly string ChuoiKetNoi =
              @"Data Source=DESKTOP-7DQF29G\SQLEXPRESS03;
    Initial Catalog=KhoLuuTruCoPhieuSQL;
    Integrated Security=True;
    TrustServerCertificate=True;";
        public List<string> LayDanhSachMaTheoDoi()
        {
            var list = new List<string>();
            using (SqlConnection conn = new SqlConnection(ChuoiKetNoi))
            {
                conn.Open();
                string truyvan = "SELECT MaCK FROM DanhSachMaCK";
                using (SqlCommand cmd = new SqlCommand(truyvan, conn))
                {
                    using (SqlDataReader NguoiDoc = cmd.ExecuteReader())
                    {
                        while (NguoiDoc.Read())
                        {
                            list.Add(NguoiDoc["MaCK"].ToString().Trim());
                        }

                    }

                }
            }
            return list;
        }
        // 2. Lấy dữ liệu bảng giá khởi tạo để đổ vào DataTable cho DataGridView

        public DataTable LayBangGia()
        {
            DataTable dt = new DataTable();
            using (SqlConnection coon = new SqlConnection(ChuoiKetNoi))
            {
                coon.Open();
                string truyvan = @" SELECT
                ds.MaCK AS [Ma CK],
                ds.NhomNganh AS [Nhóm ngành],
                ISNULL(bg.GiaThamChieu, 0) AS [Giá tham chiếu],
                ISNULL(bg.GiaTran, 0) AS [Giá trần],
                ISNULL(bg.GiaSan, 0) AS [Giá sàn],
                ISNULL(bg.GiaKhop, 0) AS [Giá hiện tại],
                ISNULL(bg.PhanTramThayDoi, 0) AS [% biến động]
            FROM DanhSachMaCK ds
            LEFT JOIN KhoLuuTruCoPhieuSQL bg
                ON ds.MaCK = bg.MaCK
            ORDER BY ds.MaCK";
                using (SqlDataAdapter adapter = new SqlDataAdapter(truyvan, coon))
                {
                    adapter.Fill(dt);
                }

            }
            return dt;
        }
        // 3. Cập nhật giá realtime từ FireAnt API hoặc luồng giả lập xuống SQL Server
        public async Task CapNhatGiaRealTimeAsync(string maCk, decimal giakhop, decimal thaydoi, decimal phantram)
        {
            using (SqlConnection coon = new SqlConnection(ChuoiKetNoi))
            {
                await coon.OpenAsync();
                string truyvan = @"UPDATE KhoLuuTruCoPhieuSQL 
                                 SET GiaKhop = @GiaKhop,
                                     ThayDoi = @ThayDoi,
                                     PhanTramThayDoi = @PhanTram,
                                     ThoiGianCapNhat = GETDATE()
                                 WHERE MaCK = @MaCK";
                using (SqlCommand cmd = new SqlCommand(truyvan, coon))
                {
                    cmd.Parameters.AddWithValue("@MaCK", maCk);
                    cmd.Parameters.AddWithValue("@GiaKhop", giakhop);
                    cmd.Parameters.AddWithValue("@ThayDoi", thaydoi);
                    cmd.Parameters.AddWithValue("@PhanTram", phantram);
                    await cmd.ExecuteNonQueryAsync();

                }
            }
        }
    }
}
