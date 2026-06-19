package com.coffee.controller;

import com.coffee.entity.OrderTotals;
import com.coffee.entity.Order;
import com.coffee.entity.User;
import com.coffee.service.CategoryService;
import com.coffee.service.CoffeeService;
import com.coffee.service.OrderService;
import com.coffee.service.RecommendationService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;
import java.util.LinkedHashMap;
import java.util.Map;

@Controller
@RequestMapping("/user")
public class UserController {
    @Resource
    private CoffeeService coffeeService;
    @Resource
    private CategoryService categoryService;
    @Resource
    private OrderService orderService;
    @Resource
    private RecommendationService recommendationService;

    @GetMapping("/home")
    public String home(@RequestParam(required = false) String keyword,
                       @RequestParam(required = false) Integer categoryId,
                       HttpSession session,
                       Model model) {
        User user = (User) session.getAttribute("loginUser");
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("coffees", coffeeService.findAvailable(keyword, categoryId));
        model.addAttribute("recommendations", recommendationService.recommendForUser(user.getId(), 4));
        model.addAttribute("keyword", keyword);
        model.addAttribute("categoryId", categoryId);
        return "user/home";
    }

    @PostMapping("/cart/add")
    public String addCart(@RequestParam Integer coffeeId,
                          @RequestParam(defaultValue = "1") Integer quantity,
                          HttpSession session) {
        Map<Integer, Integer> cart = getCart(session);
        Integer oldQuantity = cart.get(coffeeId);
        cart.put(coffeeId, oldQuantity == null ? quantity : oldQuantity + quantity);
        session.setAttribute("cart", cart);
        return "redirect:/user/cart";
    }

    @GetMapping("/cart")
    public String cart(HttpSession session, Model model) {
        OrderTotals totals = orderService.calculateCart(getCart(session));
        model.addAttribute("totals", totals);
        return "user/cart";
    }

    @PostMapping("/cart/update")
    public String updateCart(@RequestParam Integer coffeeId,
                             @RequestParam Integer quantity,
                             HttpSession session) {
        Map<Integer, Integer> cart = getCart(session);
        if (quantity <= 0) {
            cart.remove(coffeeId);
        } else {
            cart.put(coffeeId, quantity);
        }
        session.setAttribute("cart", cart);
        return "redirect:/user/cart";
    }

    @GetMapping("/cart/remove/{coffeeId}")
    public String removeCart(@PathVariable Integer coffeeId, HttpSession session) {
        getCart(session).remove(coffeeId);
        return "redirect:/user/cart";
    }

    @PostMapping("/order/create")
    public String createOrder(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loginUser");
        try {
            orderService.createOrder(user, getCart(session));
            session.removeAttribute("cart");
            return "redirect:/user/orders";
        } catch (RuntimeException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("totals", orderService.calculateCart(getCart(session)));
            return "user/cart";
        }
    }

    @GetMapping("/orders")
    public String orders(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loginUser");
        model.addAttribute("orders", orderService.findByUserId(user.getId()));
        return "user/orders";
    }

    @GetMapping("/order/{id}")
    public String orderDetail(@PathVariable Integer id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loginUser");
        Order order = orderService.findById(id);
        if (order == null || !user.getId().equals(order.getUserId())) {
            return "redirect:/user/orders";
        }
        model.addAttribute("order", order);
        model.addAttribute("backUrl", "/user/orders");
        return "order-detail";
    }

    @SuppressWarnings("unchecked")
    private Map<Integer, Integer> getCart(HttpSession session) {
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new LinkedHashMap<Integer, Integer>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }
}
