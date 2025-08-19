using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using qlshopthoitrang.Models;
using System.Collections;

namespace qlshopthoitrang.Controllers
{
    public class menuController : Controller
    {
        // GET: menu
        public ActionResult Index()
        {
            using(qlbanhangEntities6 db = new qlbanhangEntities6())
            {
                var LoaiSP = db.LoaiSPs.ToList();
                Hashtable tenloaisp = new Hashtable();
                foreach(var item in LoaiSP)
                {
                    tenloaisp.Add(item.MaLoaiSP, item.TenLoaiSP);
                }
                ViewBag.TenLoaiSP = tenloaisp;
                return PartialView("Index");
            }
            
            
        }
    }
}