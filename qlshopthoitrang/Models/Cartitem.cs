using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace qlshopthoitrang.Models
{
    [Serializable]
    public class Cartitem
    {
        public string MaSP { get; set; }
        public string TenSP { get; set; }
        public double Dongia { get; set; }
        public int SoLuong { get; set; }
        public double ThanhTien
        {
            get { return SoLuong * Dongia; }
        }



    }
}