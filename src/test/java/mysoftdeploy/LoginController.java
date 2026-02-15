package mysoftdeploy;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.ui.Model;

@Controller
public class LoginController {

    // Show login page
    @GetMapping("/login")
    public String showLoginPage() {
        return "login";  // renders login.html from templates/
    }

    // Handle form submit (very basic - just demo)
    @PostMapping("/login")
    public String doLogin(@RequestParam String username,
                          @RequestParam String password,
                          Model model) {
        if ("admin".equals(username) && "admin123".equals(password)) {
            model.addAttribute("message", "Welcome, " + username + "!");
            return "welcome";  // render welcome.html (you create next)
        } else {
            model.addAttribute("error", "Invalid username or password");
            return "login";
        }
    }
}