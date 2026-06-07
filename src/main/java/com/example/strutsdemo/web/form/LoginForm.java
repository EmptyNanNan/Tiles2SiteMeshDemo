package com.example.strutsdemo.web.form;


import lombok.Getter;
import lombok.Setter;
import org.apache.struts.action.ActionForm;

/**
 * Struts1 的表单对象。
 *
 * <p>JSP 页面里的输入框 name 如果叫 username/password，
 * Struts1 就会自动调用 setUsername/setPassword，把请求参数放进这个对象。</p>
 */
@Getter
@Setter
public class LoginForm extends ActionForm {

    private String username;
    private String password;

}
