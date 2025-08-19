using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using qlshopthoitrang.Models;
using System.IO;
using Newtonsoft.Json;
using System.Globalization;
using System.Runtime.Serialization;

namespace qlshopthoitrang.Controllers
{
    public class HangHoasController : Controller
    {
        private qlbanhangEntities6 db = new qlbanhangEntities6();

        // GET: HangHoas
        public ActionResult Index()
        {
            var hangHoas = db.HangHoas.Include(h => h.LoaiSP);
            return View(hangHoas.ToList());
        }

        // GET: HangHoas/Details/5
        public ActionResult Details(string id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            HangHoa hangHoa = db.HangHoas.Find(id);
            if (hangHoa == null)
            {
                return HttpNotFound();
            }
            return View(hangHoa);
        }

        // GET: HangHoas/Create
        [HttpGet]
        public ActionResult Create()
        {
            ViewBag.MaLoaiSP = new SelectList(db.LoaiSPs, "MaLoaiSP", "TenLoaiSP");
            return View();
        }

        // POST: HangHoas/Create
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details see https://go.microsoft.com/fwlink/?LinkId=317598.
     
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create([Bind(Include = "MaSP,TenSP,Donvitinh,Dongia,MaLoaiSP,HinhSP,ngaycapnhat")] HangHoa hangHoa,
            HttpPostedFileBase HinhSP)
        {
            
                if (HinhSP != null && HinhSP.ContentLength > 0)
                {
                    string filename = Path.GetFileName(HinhSP.FileName);
                    string path = Server.MapPath("~/images/" + filename);
                    hangHoa.HinhSP = @"images/" + filename;
                    HinhSP.SaveAs(path);
                }
               







               
                db.HangHoas.Add(hangHoa);
                db.SaveChanges();
                return RedirectToAction("Index");


            

;
           
        }

        // GET: HangHoas/Edit/5
        public ActionResult Edit(string id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            HangHoa hangHoa = db.HangHoas.Find(id);
            if (hangHoa == null)
            {
                return HttpNotFound();
            }
            ViewBag.MaLoaiSP = new SelectList(db.LoaiSPs, "MaLoaiSP", "TenLoaiSP", hangHoa.MaLoaiSP);
            return View(hangHoa);
        }

        // POST: HangHoas/Edit/5
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details see https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit([Bind(Include = "MaSP,TenSP,Donvitinh,Dongia,MaLoaiSP,HinhSP,ngaycapnhat")] HangHoa hangHoa,
            HttpPostedFileBase HinhUpLoad,string HinhSP)
        {
            if (ModelState.IsValid)
            {
                if (HinhUpLoad != null && HinhUpLoad.ContentLength > 0)
                {
                    string filename = Path.GetFileName(HinhUpLoad.FileName);
                    string path = Server.MapPath("~/images/" + filename);
                    hangHoa.HinhSP = @"images/" + filename;
                    HinhUpLoad.SaveAs(path);
                }
                else
                {
                    hangHoa.HinhSP = HinhSP;
                }
                db.Entry(hangHoa).State = EntityState.Modified;
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            ViewBag.MaLoaiSP = new SelectList(db.LoaiSPs, "MaLoaiSP", "TenLoaiSP", hangHoa.MaLoaiSP);
            return View(hangHoa);
        }

        // GET: HangHoas/Delete/5
        public ActionResult Delete(string id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            HangHoa hangHoa = db.HangHoas.Find(id);
            if (hangHoa == null)
            {
                return HttpNotFound();
            }
            return View(hangHoa);
        }

        // POST: HangHoas/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(string id)
        {
            HangHoa hangHoa = db.HangHoas.Find(id);
            db.HangHoas.Remove(hangHoa);
            db.SaveChanges();
            System.IO.File.Delete(Server.MapPath("~/" + hangHoa.HinhSP));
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
        
            
        
    }
}
