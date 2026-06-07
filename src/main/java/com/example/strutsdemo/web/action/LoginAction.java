package com.example.strutsdemo.web.action;

import com.example.strutsdemo.service.LoginService;
import com.example.strutsdemo.web.form.LoginForm;
import org.apache.struts.action.Action;
import org.apache.struts.action.ActionForm;
import org.apache.struts.action.ActionForward;
import org.apache.struts.action.ActionMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Struts1 的控制器类。
 *
 * <p>请求 /login.do 会先进入 web.xml 中配置的 ActionServlet，
 * 然后 ActionServlet 根据 struts-config.xml 找到这个 LoginAction。</p>
 */
public class LoginAction extends Action {

    private final LoginService loginService = new LoginService();

    /**
     * execute 是 Struts1 Action 的入口方法。
     *
     * <p>返回 mapping.findForward("success") 时，会跳转到 struts-config.xml 中
     * 名为 success 的页面；返回 error 时则进入失败页。</p>
     */
    @Override
    public ActionForward execute(
            ActionMapping mapping,
            ActionForm form,
            HttpServletRequest request,
            HttpServletResponse response) {

        LoginForm loginForm = (LoginForm) form;

        boolean validUser = loginService.isValidUser(
                loginForm.getUsername(),
                loginForm.getPassword());

        if (validUser) {
            request.setAttribute("username", loginForm.getUsername());
            return mapping.findForward("success");
        }

        request.setAttribute("message", "用户名或密码错误，请使用 admin / 123456 试试。");
        return mapping.findForward("error");
    }
}
