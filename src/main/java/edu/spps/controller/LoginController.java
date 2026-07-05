package edu.spps.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import edu.spps.model.AdminModel;
import edu.spps.service.AdminService;
import edu.spps.service.TeacherService;
import jakarta.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    AdminService adminservice;

    @Autowired
    TeacherService teacherService;

    // HOME PAGE
    @GetMapping("/")
    public String home() {
        return "LandingPage";
    }

    // ✅ SHOW LOGIN PAGE (IMPORTANT FIX)
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // LOGIN PROCESS
    @PostMapping("/login")
    public String doLogin(@RequestParam String username,
                          @RequestParam String password,
                          HttpSession session,
                          Model model) {

        AdminModel admin = adminservice.findAdminByEmail(username);

        if (admin != null && admin.getPassword() != null
                && admin.getPassword().equals(password)) {

            session.setAttribute("admin", admin);
            return "redirect:/admin/dashboard";
        }

        model.addAttribute("error", "Invalid username or password");
        return "redirect:/dashboard";
    }

    @GetMapping("/dashboard")
    public String dashboard(Authentication auth) {

        String role = auth.getAuthorities().iterator().next().getAuthority();

        if (role.equals("ROLE_ADMIN"))
            return "redirect:/admin/dashboard";
        else if (role.equals("ROLE_TEACHER"))
            return "redirect:/teacher/dashboard";
        else
            return "redirect:/student/dashboard";
    }
}