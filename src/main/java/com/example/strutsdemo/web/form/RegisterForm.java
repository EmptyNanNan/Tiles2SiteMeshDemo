package com.example.strutsdemo.web.form;

import lombok.Getter;
import lombok.Setter;
import org.apache.struts.action.ActionErrors;
import org.apache.struts.action.ActionForm;
import org.apache.struts.action.ActionMapping;
import org.apache.struts.action.ActionMessage;

import javax.servlet.http.HttpServletRequest;

/**
 * 注册表单。演示 Struts1 的 ActionForm 校验机制：
 * 重写 validate() 方法，返回 ActionErrors。
 */
@Getter
@Setter
public class RegisterForm extends ActionForm {

    private String username;
    private String password;
    private String confirmPassword;

    @Override
    public ActionErrors validate(ActionMapping mapping, HttpServletRequest request) {
        ActionErrors errors = new ActionErrors();

        if (username == null || username.trim().isEmpty()) {
            errors.add("username", new ActionMessage("error.username.required"));
        }
        if (password == null || password.trim().isEmpty()) {
            errors.add("password", new ActionMessage("error.password.required"));
        }
        if (confirmPassword == null || !confirmPassword.equals(password)) {
            errors.add("confirmPassword", new ActionMessage("error.password.mismatch"));
        }

        return errors;
    }
}
