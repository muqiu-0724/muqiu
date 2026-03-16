package com.lijiaxin.homework;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class MyFirstServlet  extends HttpServlet {
    /**
     * @param req
     * @param resp
     * @throws ServletException
     * @throws IOException
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {// 1. 设置响应的内容类型为 text/html，并指定编码为 UTF-8 (防止中文乱码)
        resp.setContentType("text/html;charset=UTF-8");


        java.io.PrintWriter out = resp.getWriter();

        java.util.Date now = new java.util.Date();
        // 定义时间格式：例如 "Sun Mar 15 21:57:00 CST 2026"
        // EEE: 星期几, MMM: 月份, dd: 日期, HH:mm:ss: 时间, zzz: 时区, yyyy: 年份
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("EEE MMM dd HH:mm:ss zzz yyyy");
        String currentTimeStr = sdf.format(now);


        out.println("<html>");
        out.println("<body>");

        // 输出姓名
        out.println("<h3>Name : zhuyuxuan</h3>");

        // 输出学号
        out.println("<h3>ID : 2024061010000332</h3>");

        // 输出日期和时间
        // 拼接字符串： "Date and Time " + 刚才格式化好的时间
        out.println("<h3>Date and Time " + currentTimeStr + "</h3>");

        out.println("</body>");
        out.println("</html>");

        out.flush();
        out.close();
        super.doGet(req, resp);
    }
}