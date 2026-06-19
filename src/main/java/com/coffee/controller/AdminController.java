package com.coffee.controller;

import com.coffee.entity.Category;
import com.coffee.entity.Coffee;
import com.coffee.entity.DiscountStrategy;
import com.coffee.entity.User;
import com.coffee.service.CategoryService;
import com.coffee.service.CoffeeService;
import com.coffee.service.DiscountStrategyService;
import com.coffee.service.OrderService;
import com.coffee.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.annotation.Resource;

@Controller
@RequestMapping("/admin")
public class AdminController {
    @Resource
    private CoffeeService coffeeService;
    @Resource
    private CategoryService categoryService;
    @Resource
    private DiscountStrategyService strategyService;
    @Resource
    private UserService userService;
    @Resource
    private OrderService orderService;

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("coffees", coffeeService.findHot(5));
        model.addAttribute("orders", orderService.findAll(null));
        return "admin/dashboard";
    }

    @GetMapping("/coffees")
    public String coffeeList(@RequestParam(required = false) String keyword,
                             @RequestParam(required = false) Integer categoryId,
                             Model model) {
        model.addAttribute("coffees", coffeeService.findAll(keyword, categoryId));
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("keyword", keyword);
        model.addAttribute("categoryId", categoryId);
        return "admin/coffee-list";
    }

    @GetMapping("/coffee/form")
    public String coffeeForm(@RequestParam(required = false) Integer id, Model model) {
        Coffee coffee = id == null ? new Coffee() : coffeeService.findById(id);
        model.addAttribute("coffee", coffee);
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("strategies", strategyService.findEnabled());
        return "admin/coffee-form";
    }

    @PostMapping("/coffee/save")
    public String saveCoffee(@ModelAttribute Coffee coffee) {
        coffeeService.save(coffee);
        return "redirect:/admin/coffees";
    }

    @GetMapping("/coffee/delete/{id}")
    public String deleteCoffee(@PathVariable Integer id) {
        coffeeService.delete(id);
        return "redirect:/admin/coffees";
    }

    @GetMapping("/categories")
    public String categoryList(Model model) {
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("category", new Category());
        return "admin/category-list";
    }

    @GetMapping("/category/edit/{id}")
    public String editCategory(@PathVariable Integer id, Model model) {
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("category", categoryService.findById(id));
        return "admin/category-list";
    }

    @PostMapping("/category/save")
    public String saveCategory(@ModelAttribute Category category) {
        categoryService.save(category);
        return "redirect:/admin/categories";
    }

    @GetMapping("/category/delete/{id}")
    public String deleteCategory(@PathVariable Integer id) {
        categoryService.delete(id);
        return "redirect:/admin/categories";
    }

    @GetMapping("/strategies")
    public String strategyList(Model model) {
        model.addAttribute("strategies", strategyService.findAll());
        model.addAttribute("strategy", new DiscountStrategy());
        return "admin/strategy-list";
    }

    @GetMapping("/strategy/edit/{id}")
    public String editStrategy(@PathVariable Integer id, Model model) {
        model.addAttribute("strategies", strategyService.findAll());
        model.addAttribute("strategy", strategyService.findById(id));
        return "admin/strategy-list";
    }

    @PostMapping("/strategy/save")
    public String saveStrategy(@ModelAttribute DiscountStrategy strategy) {
        strategyService.save(strategy);
        return "redirect:/admin/strategies";
    }

    @GetMapping("/strategy/delete/{id}")
    public String deleteStrategy(@PathVariable Integer id) {
        strategyService.delete(id);
        return "redirect:/admin/strategies";
    }

    @GetMapping("/users")
    public String userList(@RequestParam(required = false) String keyword, Model model) {
        model.addAttribute("users", userService.findAll(keyword));
        model.addAttribute("keyword", keyword);
        model.addAttribute("user", new User());
        return "admin/user-list";
    }

    @GetMapping("/user/edit/{id}")
    public String editUser(@PathVariable Integer id, Model model) {
        model.addAttribute("users", userService.findAll(null));
        model.addAttribute("user", userService.findById(id));
        return "admin/user-list";
    }

    @PostMapping("/user/save")
    public String saveUser(@ModelAttribute User user) {
        userService.save(user);
        return "redirect:/admin/users";
    }

    @GetMapping("/user/delete/{id}")
    public String deleteUser(@PathVariable Integer id) {
        userService.delete(id);
        return "redirect:/admin/users";
    }

    @GetMapping("/orders")
    public String orderList(@RequestParam(required = false) String keyword, Model model) {
        model.addAttribute("orders", orderService.findAll(keyword));
        model.addAttribute("keyword", keyword);
        return "admin/order-list";
    }

    @GetMapping("/order/{id}")
    public String orderDetail(@PathVariable Integer id, Model model) {
        model.addAttribute("order", orderService.findById(id));
        model.addAttribute("backUrl", "/admin/orders");
        return "order-detail";
    }

    @PostMapping("/order/status")
    public String updateStatus(@RequestParam Integer id, @RequestParam String status) {
        orderService.updateStatus(id, status);
        return "redirect:/admin/orders";
    }

    @GetMapping("/order/delete/{id}")
    public String deleteOrder(@PathVariable Integer id) {
        orderService.delete(id);
        return "redirect:/admin/orders";
    }
}
