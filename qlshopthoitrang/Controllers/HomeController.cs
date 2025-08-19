using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using System.Data.Entity;
using qlshopthoitrang.Models;
using PagedList;
using PagedList.Mvc;


namespace qlshopthoitrang.Controllers
{
    
    public class HomeController : Controller
    {
        qlbanhangEntities6 db = new qlbanhangEntities6();
        private List<HangHoa> Hanghoamoi(int count )
        {
            return db.HangHoas.OrderByDescending(a=>a.ngaycapnhat).Take(count).ToList();
        }
        public ActionResult Index(string currentFilter ,int?Page , int maloaisp =0 )
        {
            ViewBag.currentFilter = currentFilter;
            if (maloaisp == 0)
            {   
                
                int pageSize = 12;
                int pageNumber = (Page ?? 1);
                var hangmoi = Hanghoamoi(16);
                return View(hangmoi.ToPagedList(pageNumber, pageSize));
            }
            else
            {
                
                var HangHoas = db.HangHoas.Include(s => s.LoaiSP).Where(x => x.MaLoaiSP == maloaisp);
                return View (HangHoas.ToList());
            }
        }


        public ActionResult About()
        {
            ViewBag.Message = "Your application description page.";

            return View();
        }

        public ActionResult Contact()
        {
            ViewBag.Message = "Your contact page.";

            return View();
        }
    }
}