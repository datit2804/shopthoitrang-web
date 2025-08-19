using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

using System.Data.Entity;
using qlshopthoitrang.Models;
using PagedList;

namespace qlshopthoitrang.Controllers
{
    public class LoaisanphamController : Controller
    {
        // GET: Loaisanpham
        qlbanhangEntities6 db = new qlbanhangEntities6();
        private List<HangHoa> Hanghoamoi(int count)
        {
            return db.HangHoas.OrderByDescending(a => a.ngaycapnhat).Take(count).ToList();
        }
        public ActionResult Index(int maloaisp = 0)
        {

            if (maloaisp == 0)
            {


                var hangmoi = Hanghoamoi(16);
                return View(hangmoi.ToList());
            }
            else
            {

                var HangHoas = db.HangHoas.Include(s => s.LoaiSP).Where(x => x.MaLoaiSP == maloaisp);
                return View(HangHoas.ToList());
            }
        }
    }
}