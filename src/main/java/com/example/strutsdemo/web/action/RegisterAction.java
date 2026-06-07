package com.example.strutsdemo.web.action;

import com.example.strutsdemo.service.UserService;
import com.example.strutsdemo.web.form.RegisterForm;
import org.apache.struts.action.Action;
import org.apache.struts.action.ActionForm;
import org.apache.struts.action.ActionForward;
import org.apache.struts.action.ActionMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RegisterAction extends Action {

    private final UserService userService = new UserService();

    @Override
    public ActionForward execute(
            ActionMapping mapping, ActionForm form,
            HttpServletRequest request, HttpServletResponse response) {

        RegisterForm registerForm = (RegisterForm) form;
        String username = registerForm.getUsername();
        String password = registerForm.getPassword();
        String confirmPassword = registerForm.getConfirmPassword();

        if (username == null || username.trim().isEmpty()) {
            request.setAttribute("errorMessage", "用户名不能为空。");
            return mapping.findForward("input");
        }
        if (password == null || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "密码不能为空。");
            return mapping.findForward("input");
        }
        if (!password.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "两次密码输入不一致。");
            return mapping.findForward("input");
        }
        if (userService.isUsernameTaken(username)) {
            request.setAttribute("errorMessage", "用户名 \"" + username + "\" 已被注册，请换一个。");
            return mapping.findForward("input");
        }

        userService.register(username, password);
        request.setAttribute("username", username);
        return mapping.findForward("success");
    }
}
