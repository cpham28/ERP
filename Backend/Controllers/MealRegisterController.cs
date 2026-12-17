using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Http;
using ERPSmart.Api.Models;

namespace ERPSmart.Api.Controllers {
  [RoutePrefix("api/meal-register")]
  public class MealRegisterController : ApiController {
    // GET only: starter endpoint returns sample rows. No write endpoints are provided.
    [HttpGet, Route("")]
    public IHttpActionResult Get(string customer = "HENGSHUO", int? year = null, int? month = null) {
      var y = year ?? DateTime.Today.Year;
      var m = month ?? DateTime.Today.Month;
      if (m < 1 || m > 12) return BadRequest("month must be between 1 and 12");
      var days = DateTime.DaysInMonth(y, m);
      var rows = Enumerable.Range(1, days).Select(d => new MealRegisterDto {
        WorkDate = new DateTime(y, m, d),
        LunchStandard = 0, LunchMeat = 0, LunchVegetarian = 0,
        DinnerStandard = 0, DinnerMeat = 0, DinnerVegetarian = 0,
        TotalMeals = 0, Amount = 0m, Note = ""
      }).ToList();
      return Ok(new { isSampleData = true, customer = customer, year = y, month = m, rows = rows });
    }
  }
}