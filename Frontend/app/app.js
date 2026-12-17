(function () {
  'use strict';
  angular.module('erpSmartApp', [])
    .controller('MainController', ['$http', function ($http) {
      var vm = this;
      vm.isLoggedIn = false;
      vm.sidebarCollapsed = false;
      vm.page = 'dashboard';
      vm.today = new Date();
      vm.login = {};
      vm.apiBaseUrl = '/ERPSmartApi/api'; // sửa theo đường dẫn triển khai IIS
      vm.menu = [
        { key:'sales', name:'Bán hàng', icon:'◇' },
        { key:'meal', name:'Bảng kê cơm', icon:'♨' },
        { key:'purchase', name:'Mua hàng', icon:'🛒' },
        { key:'purchase-orders', name:'Đơn mua hàng', icon:'▣' },
        { key:'inventory', name:'Tồn kho', icon:'▤' },
        { key:'debt', name:'Công nợ', icon:'▣' },
        { key:'kitchen-profit', name:'Lãi lỗ theo bếp', icon:'⌁' },
        { key:'business-result', name:'Kết quả kinh doanh', icon:'⌁' },
        { key:'reports', name:'Báo cáo', icon:'▥' }
      ];
      vm.customers = ['HENGSHUO', 'Khách hàng mẫu 02', 'Khách hàng mẫu 03'];
      vm.meal = { customer: vm.customers[0], month: new Date().toISOString().slice(0,7) };
      vm.mealTotal = 96562800;
      vm.days = [];

      vm.demoLogin = function () { vm.isLoggedIn = true; vm.go('dashboard'); vm.buildDays(); };
      vm.logout = function () { vm.isLoggedIn = false; vm.login = {}; };
      vm.go = function (page) { vm.page = page; if (page === 'meal') vm.buildDays(); };
      vm.pageName = function () {
        var item = vm.menu.find(function (x) { return x.key === vm.page; });
        return item ? item.name : 'Dashboard';
      };
      vm.pageIcon = function () {
        var item = vm.menu.find(function (x) { return x.key === vm.page; });
        return item ? item.icon : '▦';
      };
      vm.monthLabel = function () {
        if (!vm.meal.month) return '';
        var p = vm.meal.month.split('-');
        return 'Tháng ' + Number(p[1]) + '/' + p[0];
      };
      vm.changeMonth = function (offset) {
        var d = new Date(vm.meal.month + '-01T00:00:00');
        d.setMonth(d.getMonth() + offset);
        vm.meal.month = d.getFullYear() + '-' + String(d.getMonth()+1).padStart(2,'0');
        vm.buildDays();
      };
      vm.buildDays = function () {
        if (!vm.meal.month) return;
        var parts = vm.meal.month.split('-'), year = +parts[0], month = +parts[1];
        var count = new Date(year, month, 0).getDate();
        var names = ['CN','T2','T3','T4','T5','T6','T7'];
        vm.days = [];
        for (var d=1; d<=count; d++) {
          var date = new Date(year, month-1, d);
          var dayNo = date.getDay();
          vm.days.push({
            label: names[dayNo] + ' ' + String(d).padStart(2,'0') + '/' + String(month).padStart(2,'0'),
            values: [0,0,0,0,0,0],
            total: 0, amount: 0,
            isToday: date.toDateString() === new Date().toDateString()
          });
        }
      };
    }]);
})();