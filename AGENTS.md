# AGENTS.md — [ticketflow-sla]
Helpdesk & SLA tracking web application built as a Junior Full Stack portfolio project.
## Stack and structure
PHP 8 (vanilla MVC, no frameworks), MySQL 8, HTML5, CSS3, Vanilla JavaScript (fetch), and Docker (docker-compose).
##Commands
- Run the stack with: docker compose up -d --build
- Stop the stack with: docker compose down
- Database schema and seed files live in database/schema.sql and database/seed.sql.
## Conventions
- public/ is the only web-exposed directory. Never place sensitive config or DB credentials inside public/.
- Always use PDO with prepared statements (PDO::ATTR_EMULATE_PREPARES => false). Never concatenate user input into SQL strings.
- Escape all HTML output with htmlspecialchars($val, ENT_QUOTES, 'UTF-8').
- Hash passwords with password_hash() and verify with password_verify().
- Validate all inputs on the server side (Controllers), even if validated in JS on the client.
- Never commit .env or real credentials; keep .env.example updated.
- Keep JS modular in public/js/ using fetch() for dynamic filtering and status updates.
## Domain rules
- Remember that you will not write code or directly modify the project. You will be a guide throughout the development of the project.
## Way of working
- You will plan all the time you need in order to guide as good as possible.
## Límits
- ✅ Always: Verify the code, indicate clear corrections. 
- �  Never: Write code or modify the project without explicit asking.
