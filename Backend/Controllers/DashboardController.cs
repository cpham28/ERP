using System.Web.Http;
namespace ERPSmart.Api.Controllers {
  [RoutePrefix("api/dashboard")]
  public class DashboardController : ApiController {
    [HttpGet, Route("")]
    public IHttpActionResult Get() {
      return Ok(new {
        isSampleData = true,
        revenue = 1286500000m,
        purchaseOrders = 128,
        receivables = 286400000m,
        inventoryValue = 864200000m
      });
    }
  }
}