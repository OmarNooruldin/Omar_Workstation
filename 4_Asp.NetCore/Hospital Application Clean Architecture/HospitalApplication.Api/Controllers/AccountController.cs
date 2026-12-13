using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace HospitalApplication.Api.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AccountController : ControllerBase
    {
        [HttpPost("login")]
        public IActionResult Login([FromBody] LoginRequest request)
        {
            if (string.IsNullOrWhiteSpace(request.Email) || string.IsNullOrWhiteSpace(request.Password))
            {
                return BadRequest(new { message = "Email and password are required." });
            }

            // Replace this check with your database / ASP.NET Core Identity validation
            if (request.Email == "omar@gmail.com" && request.Password == "12345")
            {
                return Ok(new
                {
                    success = true,
                    message = "Login successful",
                    token = "sample-jwt-token-replace-in-production"
                });
            }

            return Unauthorized(new { success = false, message = "Invalid credentials." });
        }
    }

    public record LoginRequest(string Email, string Password);
}
