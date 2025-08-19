using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using qlshopthoitrang.Models;

namespace qlshopthoitrang.Controllers
{
    public class KhachHangsController : Controller
    {
        private qlbanhangEntities6 db = new qlbanhangEntities6();

        // GET: KhachHangs
        public ActionResult Index()
        {
            return View(db.KhachHangs.ToList());
        }

        // GET: KhachHangs/Details/5
        public ActionResult Details(string id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            KhachHang khachHang = db.KhachHangs.Find(id);
            if (khachHang == null)
            {
                return HttpNotFound();
            }
            return View(khachHang);
        }

        // GET: KhachHangs/Create
        //loi create chi co the dang nhap
        public ActionResult Create()
        {
            return View();
        }

        // POST: KhachHangs/Create
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details see https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create([Bind(Include = "MaKH,TenKH,DiaChi,DienThoai,Fax,Email")] KhachHang khachHang)
        {
            if (ModelState.IsValid)
            {
                db.KhachHangs.Add(khachHang);
                db.SaveChanges();
                return RedirectToAction("Dangnhap");
            }

            return View(khachHang);
        }
        // loi create ko tao dc
        // user dang nhap ten : Bong Hong mat khau:084088800256
        // admin Ten dang nhap : Tuan Dat  mat khau :dat2892004
        // admin ten : aaa  matkhau: 0913123456
        public ActionResult Dangnhap(KhachHang user)
        {
            var taikhoanform = user.TenKH;
            var matkhauform = user.Fax;
            var userCheck = db.KhachHangs.SingleOrDefault(x => x.TenKH.Equals(taikhoanform) && x.Fax.Equals(matkhauform));
              admin ad = db.admins.SingleOrDefault(n => n.Hoten == user.TenKH && n.passadmin == user.Fax);
            if (user != null)
            {
              
                if (ad != null)
                {
                    Session["admin"] = ad;
                    return RedirectToAction("Index", "HangHoas");
                }
                else if (userCheck != null)
                {
                    Session["User"] = userCheck;
                    return RedirectToAction("Index", "Home");
                }
                else
                    
                return View(); 
                
            }
            else
               
            return View();






        }

        // GET: KhachHangs/Edit/5
        public ActionResult Edit(string id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            KhachHang khachHang = db.KhachHangs.Find(id);
            if (khachHang == null)
            {
                return HttpNotFound();
            }
            return View(khachHang);
        }

        // POST: KhachHangs/Edit/5
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details see https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit([Bind(Include = "MaKH,TenKH,DiaChi,DienThoai,Fax,Email")] KhachHang khachHang)
        {
            if (ModelState.IsValid)
            {
                db.Entry(khachHang).State = EntityState.Modified;
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            return View(khachHang);
        }

        // GET: KhachHangs/Delete/5
        public ActionResult Delete(string id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            KhachHang khachHang = db.KhachHangs.Find(id);
            if (khachHang == null)
            {
                return HttpNotFound();
            }
            return View(khachHang);
        }

        // POST: KhachHangs/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(string id)
        {
            KhachHang khachHang = db.KhachHangs.Find(id);
            db.KhachHangs.Remove(khachHang);
            db.SaveChanges();
            return RedirectToAction("Index");
        }

        protected override void Dispose(bool disposing)
        {
            if (disposing)
            {
                db.Dispose();
            }
            base.Dispose(disposing);
        }
       
        public ActionResult Dangxuat()
        {
            Session["User"] = null;
            return RedirectToAction("Index","Home");
        }
        public ActionResult Dangxuatadmin()
        {
            Session["admin"] = null;
            return RedirectToAction("Index", "Home");
        }
    }
}
