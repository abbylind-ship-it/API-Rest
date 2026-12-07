-- =============================================================
--  JobsApi · Base de datos para MySQL 8
--  Ejecutar:  mysql -u root -p < database/mysql.sql
-- =============================================================

DROP DATABASE IF EXISTS jobs_db;
CREATE DATABASE jobs_db CHARACTER SET utf8mb4;
USE jobs_db;

CREATE TABLE companies (
  id             INT          AUTO_INCREMENT PRIMARY KEY,
  name           VARCHAR(150) NOT NULL,
  description    TEXT,
  contact_email  VARCHAR(150) NOT NULL,
  contact_phone  VARCHAR(30)
);

-- Cada empleo tiene su propia empresa (relación 1 a 1 en este ejercicio).
-- ON DELETE CASCADE: al borrar la empresa se borra su empleo.
CREATE TABLE jobs (
  id           INT          AUTO_INCREMENT PRIMARY KEY,
  title        VARCHAR(150) NOT NULL,
  type         VARCHAR(20)  NOT NULL,
  description  TEXT,
  location     VARCHAR(120) NOT NULL,
  salary       VARCHAR(30)  NOT NULL,
  company_id   INT          NOT NULL,
  FOREIGN KEY (company_id) REFERENCES companies (id) ON DELETE CASCADE
);

-- Datos iniciales (los 5 empleos de src/jobs.json)
INSERT INTO companies (name, description, contact_email, contact_phone) VALUES
  ('NewTek Solutions', 'NewTek Solutions is a leading technology company specializing in web development and digital solutions. We pride ourselves on delivering high-quality products and services to our clients while fostering a collaborative and innovative work environment.', 'contact@teksolutions.com', '555-555-5555'),
  ('Veneer Solutions', 'Veneer Solutions is a creative agency specializing in digital design and development. Our team is dedicated to pushing the boundaries of creativity and innovation to deliver exceptional results for our clients.', 'contact@loremipsum.com', '555-555-5555'),
  ('Dolor Cloud', 'Dolor Cloud is a leading technology company specializing in digital solutions for businesses of all sizes. With a focus on innovation and customer satisfaction, we are committed to delivering cutting-edge products and services.', 'contact@dolorsitamet.com', '555-555-5555'),
  ('Alpha Elite', 'Alpha Elite is a dynamic startup specializing in digital marketing and web development. We are committed to fostering a diverse and inclusive workplace where creativity and innovation thrive.', 'contact@adipisicingelit.com', '555-555-5555'),
  ('Browning Technologies', 'Browning Technologies is a rapidly growing technology company specializing in e-commerce solutions. We offer a dynamic and collaborative work environment where employees are encouraged to think creatively and innovate.', 'contact@consecteturadipisicing.com', '555-555-5555');

INSERT INTO jobs (title, type, description, location, salary, company_id) VALUES
  ('Senior React Developer', 'Full-Time', 'We are seeking a talented Front-End Developer to join our team in Boston, MA. The ideal candidate will have strong skills in HTML, CSS, and JavaScript, with experience working with modern JavaScript frameworks such as React or Angular.', 'Boston, MA', '$70K - $80K', 1),
  ('Front-End Engineer (React & Redux)', 'Full-Time', 'Join our team as a Front-End Developer in sunny Miami, FL. We are looking for a motivated individual with a passion for crafting beautiful and responsive web applications. Experience with UI/UX design principles and a strong attention to detail are highly desirable.', 'Miami, FL', '$70K - $80K', 2),
  ('React.js Dev', 'Full-Time', 'Are you passionate about front-end development? Join our team in vibrant Brooklyn, NY, and work on exciting projects that make a difference. We offer competitive compensation and a collaborative work environment where your ideas are valued.', 'Brooklyn, NY', '$70K - $80K', 3),
  ('React Front-End Developer', 'Part-Time', 'Join our team as a Part-Time Front-End Developer in beautiful Phoenix, AZ. We are looking for a self-motivated individual with a passion for creating engaging user experiences. This position offers flexible hours and the opportunity to work remotely.', 'Phoenix, AZ', '$60K - $70K', 4),
  ('Full Stack React Developer', 'Full-Time', 'Exciting opportunity for a Full-Time Front-End Developer in bustling Atlanta, GA. We are seeking a talented individual with a passion for building elegant and scalable web applications. Join our team and make an impact!', 'Atlanta, GA', '$90K - $100K', 5);