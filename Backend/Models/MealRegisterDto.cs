using System;
namespace ERPSmart.Api.Models {
  public class MealRegisterDto {
    public DateTime WorkDate { get; set; }
    public int LunchStandard { get; set; }
    public int LunchMeat { get; set; }
    public int LunchVegetarian { get; set; }
    public int DinnerStandard { get; set; }
    public int DinnerMeat { get; set; }
    public int DinnerVegetarian { get; set; }
    public int TotalMeals { get; set; }
    public decimal Amount { get; set; }
    public string Note { get; set; }
  }
}