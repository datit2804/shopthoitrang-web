using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Antlr.Runtime.Tree;
using qlshopthoitrang.Models;
using System.Net;
using System.Net.Mail;
using System.Globalization;

namespace qlshopthoitrang.Controllers
{
    public class GiohangController : Controller
    {
        private qlbanhangEntities6 db = new qlbanhangEntities6();
        // GET: Giohang
        public ActionResult Index()
        {
            List<Cartitem> giohang = Session["giohang"] as List<Cartitem>;
            return View(giohang);
        }
        //khai bao pt san pham
        public RedirectToRouteResult AddToCart (string MaSP)
        {
            if (Session["giohang"] == null)
            {
                Session["giohang"] = new List<Cartitem>();
            }
            List<Cartitem> giohang = Session["giohang"] as List<Cartitem>;
            if(giohang.FirstOrDefault(m=>m.MaSP == MaSP)==null) {
                HangHoa sp = db.HangHoas.Find(MaSP);
                Cartitem newItem = new Cartitem();
                newItem.MaSP = MaSP;
                newItem.TenSP = sp.TenSP;
                newItem.SoLuong = 1;
                newItem.Dongia = Convert.ToDouble(sp.Dongia);
                giohang.Add(newItem);
            }
            else
            {
                Cartitem carditem = giohang.FirstOrDefault(m=>m.MaSP == MaSP);
                carditem.SoLuong++;

            }
            Session["giohang"] = giohang;
            return RedirectToAction("Index");

        }
        public RedirectToRouteResult Update (string MaSP, int txtSoluong)
        {
            List<Cartitem> giohang = Session["giohang"] as List<Cartitem>;
            Cartitem item = giohang.FirstOrDefault(m=>m.MaSP== MaSP);
            if(item!=null) {
                item.SoLuong = txtSoluong;
                Session["giohang"] = giohang;

            }
            return RedirectToAction("Index");

         }
        public RedirectToRouteResult DelCartitem (string MaSP)
        {
            List<Cartitem> giohang = Session["giohang"] as List<Cartitem>;
            Cartitem item = giohang.FirstOrDefault(m => m.MaSP == MaSP);
            if (item != null)
            {
                giohang.Remove(item);
                Session["giohang"] = giohang;

            }
            return RedirectToAction("Index");
        }
        public ActionResult Order(string Email, string Phone)
        {
            List<Cartitem> giohang = Session["giohang"] as List<Cartitem>;
            string sMsg = "<html><body><table border = '1' ><caption> Thông tin đặt hàng </caption><tr><th>STT</th><th>Tên hàng </th><th>Số lượng </th><th>Đơn giá </th><th>Thành tiền </th><tr>";
            int i = 0;
            double tongtien = 0;
            foreach (Cartitem item in giohang)
            {
                i++;
                sMsg += "<tr>";
                sMsg += "<td>" + i.ToString() + "</td>";
                sMsg += "<td>" + item.TenSP + "</td>";
                sMsg += "<td>" + item.SoLuong.ToString() + "</td>";
                sMsg += "<td>" + item.Dongia.ToString() + "</td>";
                sMsg += "<td>" + String.Format("{0:#,###}", item.SoLuong * item.Dongia) + "</td>";
                sMsg += "<tr";
                tongtien += item.SoLuong * item.Dongia;
            }
            sMsg += "<tr><th colspan='5' > Tổng cộng :"
                + String.Format("{0:#,### VND }", tongtien) + "</th></tr></table>";
            MailMessage mail = new MailMessage("diachimailnguoigoi@gmail.com", Email, " Thông tin đơn hàng ", sMsg);
            SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
            client.EnableSsl = true;
            client.Credentials = new NetworkCredential("diachinguoigoi ", "gowc aiok zwxu fhes");
            mail.IsBodyHtml = true;
            client.Send(mail);

            return RedirectToAction("Index ", "Home");

            // gioi mail choi khach hang


        }

        //public ActionResult order()
        //{

        //    return View();
        //}



    }
}