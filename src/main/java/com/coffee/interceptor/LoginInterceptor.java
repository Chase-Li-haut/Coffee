package com.coffee.interceptor;

import com.coffee.entity.User;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class LoginInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        User loginUser = (User) request.getSession().getAttribute("loginUser");
        String contextPath = request.getContextPath();
        String uri = request.getRequestURI();
        if (loginUser == null) {
            response.sendRedirect(contextPath + "/login");
            return false;
        }
        if (uri.startsWith(contextPath + "/admin") && !"ADMIN".equals(loginUser.getRole())) {
            response.sendRedirect(contextPath + "/login");
            return false;
        }
        if (uri.startsWith(contextPath + "/user") && !"USER".equals(loginUser.getRole())) {
            response.sendRedirect(contextPath + "/login");
            return false;
        }
        return true;
    }
}
