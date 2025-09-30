
-- https://www3.ntu.edu.sg/home/ehchua/programming/sql/SampleDatabases.html#zz-3.1
-- https://github.com/jamesmosq/Base-de-datos-SQL_Universidad
-- Crear base de datos
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- Tabla: departments
CREATE TABLE departments (
                             dept_no CHAR(4) PRIMARY KEY,
                             dept_name VARCHAR(40) NOT NULL UNIQUE
);

-- Tabla: employees
CREATE TABLE employees (
                           emp_no INT(10) PRIMARY KEY,
                           birth_date DATE NOT NULL,
                           first_name VARCHAR(14) NOT NULL,
                           last_name VARCHAR(16) NOT NULL,
                           gender ENUM('M', 'F') NOT NULL,
                           hire_date DATE NOT NULL
);

-- Tabla: dept_manager
CREATE TABLE dept_manager (
                              dept_no CHAR(4) NOT NULL,
                              emp_no INT(10) NOT NULL,
                              from_date DATE NOT NULL,
                              to_date DATE NOT NULL,
                              PRIMARY KEY (dept_no, emp_no),
                              FOREIGN KEY (dept_no) REFERENCES departments(dept_no) ON DELETE CASCADE ON UPDATE CASCADE,
                              FOREIGN KEY (emp_no) REFERENCES employees(emp_no) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Tabla: dept_emp (relación empleados-departamentos)
CREATE TABLE dept_emp (
                          emp_no INT(10) NOT NULL,
                          dept_no CHAR(4) NOT NULL,
                          from_date DATE NOT NULL,
                          to_date DATE NOT NULL,
                          PRIMARY KEY (emp_no, dept_no),
                          FOREIGN KEY (emp_no) REFERENCES employees(emp_no) ON DELETE CASCADE ON UPDATE CASCADE,
                          FOREIGN KEY (dept_no) REFERENCES departments(dept_no) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Tabla: salaries
CREATE TABLE salaries (
                          emp_no INT(10) NOT NULL,
                          salary INT(11) NOT NULL,
                          from_date DATE NOT NULL,
                          to_date DATE NOT NULL,
                          PRIMARY KEY (emp_no, from_date),
                          FOREIGN KEY (emp_no) REFERENCES employees(emp_no) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Tabla: titles
CREATE TABLE titles (
                        emp_no INT(10) NOT NULL,
                        title VARCHAR(50) NOT NULL,
                        from_date DATE NOT NULL,
                        to_date DATE,
                        PRIMARY KEY (emp_no, title, from_date),
                        FOREIGN KEY (emp_no) REFERENCES employees(emp_no) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Crear índices para mejorar el rendimiento
CREATE INDEX idx_dept_manager_emp ON dept_manager(emp_no);
CREATE INDEX idx_dept_emp_dept ON dept_emp(dept_no);
CREATE INDEX idx_salaries_emp ON salaries(emp_no);
CREATE INDEX idx_titles_emp ON titles(emp_no);
CREATE INDEX idx_employees_name ON employees(last_name, first_name);
CREATE INDEX idx_departments_name ON departments(dept_name);


-- Insertar departamentos
INSERT INTO departments (dept_no, dept_name) VALUES
                                                 ('D001', 'Ventas'),
                                                 ('D002', 'Marketing'),
                                                 ('D003', 'Recursos Humanos'),
                                                 ('D004', 'Tecnología'),
                                                 ('D005', 'Finanzas'),
                                                 ('D006', 'Operaciones'),
                                                 ('D007', 'Atención al Cliente'),
                                                 ('D008', 'Investigación y Desarrollo'),
                                                 ('D009', 'Legal');

-- Insertar empleados
INSERT INTO employees (emp_no, birth_date, first_name, last_name, gender, hire_date) VALUES
                                                                                         (10001, '1985-03-15', 'María', 'García', 'F', '2010-01-15'),
                                                                                         (10002, '1982-07-22', 'Carlos', 'Rodríguez', 'M', '2008-03-20'),
                                                                                         (10003, '1990-11-08', 'Ana', 'Martínez', 'F', '2015-06-10'),
                                                                                         (10004, '1988-05-30', 'José', 'López', 'M', '2012-09-05'),
                                                                                         (10005, '1983-12-18', 'Carmen', 'González', 'F', '2009-11-12'),
                                                                                         (10006, '1987-09-25', 'Luis', 'Fernández', 'M', '2013-02-28'),
                                                                                         (10007, '1992-04-12', 'Isabel', 'Sánchez', 'F', '2016-08-15'),
                                                                                         (10008, '1986-08-07', 'Miguel', 'Ramírez', 'M', '2011-04-22'),
                                                                                         (10009, '1989-01-20', 'Laura', 'Torres', 'F', '2014-10-08'),
                                                                                         (10010, '1984-06-14', 'Fernando', 'Flores', 'M', '2010-07-19'),
                                                                                         (10011, '1991-10-03', 'Sofía', 'Díaz', 'F', '2017-01-30'),
                                                                                         (10012, '1981-02-28', 'Ricardo', 'Morales', 'M', '2007-12-10'),
                                                                                         (10013, '1993-07-16', 'Valentina', 'Castro', 'F', '2018-05-14'),
                                                                                         (10014, '1987-11-29', 'Diego', 'Vargas', 'M', '2013-09-25'),
                                                                                         (10015, '1985-04-05', 'Gabriela', 'Ruiz', 'F', '2011-03-08'),
                                                                                         (10016, '1988-12-11', 'Andrés', 'Herrera', 'M', '2014-06-17'),
                                                                                         (10017, '1990-08-23', 'Daniela', 'Mendoza', 'F', '2015-11-20'),
                                                                                         (10018, '1984-03-19', 'Pablo', 'Ortiz', 'M', '2010-08-30'),
                                                                                         (10019, '1989-06-27', 'Camila', 'Silva', 'F', '2014-02-12'),
                                                                                         (10020, '1986-09-08', 'Javier', 'Romero', 'M', '2012-05-24'),
                                                                                         (10021, '1991-01-15', 'Lucía', 'Vega', 'F', '2016-09-18'),
                                                                                         (10022, '1983-05-22', 'Alejandro', 'Medina', 'M', '2009-10-05'),
                                                                                         (10023, '1992-11-30', 'Valeria', 'Gutiérrez', 'F', '2017-07-22'),
                                                                                         (10024, '1987-07-04', 'Sergio', 'Reyes', 'M', '2013-01-16'),
                                                                                         (10025, '1994-02-18', 'Natalia', 'Cruz', 'F', '2019-04-09');

-- Insertar títulos
INSERT INTO titles (emp_no, title, from_date, to_date) VALUES
                                                           (10001, 'Gerente de Ventas', '2010-01-15', NULL),
                                                           (10002, 'Director de Marketing', '2008-03-20', NULL),
                                                           (10003, 'Analista de RRHH', '2015-06-10', '2018-06-10'),
                                                           (10003, 'Coordinadora de RRHH', '2018-06-10', NULL),
                                                           (10004, 'Desarrollador Senior', '2012-09-05', NULL),
                                                           (10005, 'Directora de Finanzas', '2009-11-12', NULL),
                                                           (10006, 'Gerente de Operaciones', '2013-02-28', NULL),
                                                           (10007, 'Ejecutiva de Atención al Cliente', '2016-08-15', NULL),
                                                           (10008, 'Ingeniero de Software', '2011-04-22', '2015-04-22'),
                                                           (10008, 'Líder Técnico', '2015-04-22', NULL),
                                                           (10009, 'Especialista en Marketing Digital', '2014-10-08', NULL),
                                                           (10010, 'Analista Financiero', '2010-07-19', NULL),
                                                           (10011, 'Desarrolladora Junior', '2017-01-30', '2019-01-30'),
                                                           (10011, 'Desarrolladora Semi-Senior', '2019-01-30', NULL),
                                                           (10012, 'Director de I+D', '2007-12-10', NULL),
                                                           (10013, 'Asistente Legal', '2018-05-14', NULL),
                                                           (10014, 'Coordinador de Operaciones', '2013-09-25', NULL),
                                                           (10015, 'Supervisora de Ventas', '2011-03-08', NULL),
                                                           (10016, 'Analista de Datos', '2014-06-17', NULL),
                                                           (10017, 'Diseñadora UX/UI', '2015-11-20', NULL),
                                                           (10018, 'Contador Senior', '2010-08-30', NULL),
                                                           (10019, 'Especialista en Reclutamiento', '2014-02-12', NULL),
                                                           (10020, 'Ejecutivo de Ventas', '2012-05-24', NULL),
                                                           (10021, 'Investigadora de Mercados', '2016-09-18', NULL),
                                                           (10022, 'Gerente de Tecnología', '2009-10-05', NULL),
                                                           (10023, 'Community Manager', '2017-07-22', NULL),
                                                           (10024, 'Supervisor de Soporte', '2013-01-16', NULL),
                                                           (10025, 'Analista de Calidad', '2019-04-09', NULL);

-- Insertar salarios
INSERT INTO salaries (emp_no, salary, from_date, to_date) VALUES
                                                              (10001, 75000, '2010-01-15', '2012-01-15'),
                                                              (10001, 82000, '2012-01-15', '2015-01-15'),
                                                              (10001, 95000, '2015-01-15', '2020-01-15'),
                                                              (10001, 105000, '2020-01-15', '9999-01-01'),
                                                              (10002, 85000, '2008-03-20', '2011-03-20'),
                                                              (10002, 95000, '2011-03-20', '2016-03-20'),
                                                              (10002, 110000, '2016-03-20', '9999-01-01'),
                                                              (10003, 45000, '2015-06-10', '2018-06-10'),
                                                              (10003, 58000, '2018-06-10', '2021-06-10'),
                                                              (10003, 65000, '2021-06-10', '9999-01-01'),
                                                              (10004, 62000, '2012-09-05', '2015-09-05'),
                                                              (10004, 72000, '2015-09-05', '2019-09-05'),
                                                              (10004, 85000, '2019-09-05', '9999-01-01'),
                                                              (10005, 90000, '2009-11-12', '2013-11-12'),
                                                              (10005, 105000, '2013-11-12', '2018-11-12'),
                                                              (10005, 120000, '2018-11-12', '9999-01-01'),
                                                              (10006, 68000, '2013-02-28', '2016-02-28'),
                                                              (10006, 78000, '2016-02-28', '2020-02-28'),
                                                              (10006, 88000, '2020-02-28', '9999-01-01'),
                                                              (10007, 42000, '2016-08-15', '2019-08-15'),
                                                              (10007, 48000, '2019-08-15', '2022-08-15'),
                                                              (10007, 52000, '2022-08-15', '9999-01-01'),
                                                              (10008, 58000, '2011-04-22', '2015-04-22'),
                                                              (10008, 72000, '2015-04-22', '2019-04-22'),
                                                              (10008, 82000, '2019-04-22', '9999-01-01'),
                                                              (10009, 52000, '2014-10-08', '2017-10-08'),
                                                              (10009, 60000, '2017-10-08', '2021-10-08'),
                                                              (10009, 68000, '2021-10-08', '9999-01-01'),
                                                              (10010, 55000, '2010-07-19', '2014-07-19'),
                                                              (10010, 63000, '2014-07-19', '2019-07-19'),
                                                              (10010, 70000, '2019-07-19', '9999-01-01'),
                                                              (10011, 38000, '2017-01-30', '2019-01-30'),
                                                              (10011, 48000, '2019-01-30', '2022-01-30'),
                                                              (10011, 56000, '2022-01-30', '9999-01-01'),
                                                              (10012, 95000, '2007-12-10', '2012-12-10'),
                                                              (10012, 108000, '2012-12-10', '2017-12-10'),
                                                              (10012, 125000, '2017-12-10', '9999-01-01'),
                                                              (10013, 40000, '2018-05-14', '2021-05-14'),
                                                              (10013, 46000, '2021-05-14', '9999-01-01'),
                                                              (10014, 56000, '2013-09-25', '2017-09-25'),
                                                              (10014, 64000, '2017-09-25', '2021-09-25'),
                                                              (10014, 70000, '2021-09-25', '9999-01-01'),
                                                              (10015, 65000, '2011-03-08', '2015-03-08'),
                                                              (10015, 73000, '2015-03-08', '2020-03-08'),
                                                              (10015, 80000, '2020-03-08', '9999-01-01'),
                                                              (10016, 54000, '2014-06-17', '2018-06-17'),
                                                              (10016, 62000, '2018-06-17', '2022-06-17'),
                                                              (10016, 68000, '2022-06-17', '9999-01-01'),
                                                              (10017, 50000, '2015-11-20', '2019-11-20'),
                                                              (10017, 58000, '2019-11-20', '9999-01-01'),
                                                              (10018, 70000, '2010-08-30', '2015-08-30'),
                                                              (10018, 78000, '2015-08-30', '2020-08-30'),
                                                              (10018, 85000, '2020-08-30', '9999-01-01'),
                                                              (10019, 48000, '2014-02-12', '2018-02-12'),
                                                              (10019, 55000, '2018-02-12', '2022-02-12'),
                                                              (10019, 60000, '2022-02-12', '9999-01-01'),
                                                              (10020, 44000, '2012-05-24', '2016-05-24'),
                                                              (10020, 50000, '2016-05-24', '2020-05-24'),
                                                              (10020, 56000, '2020-05-24', '9999-01-01'),
                                                              (10021, 52000, '2016-09-18', '2020-09-18'),
                                                              (10021, 60000, '2020-09-18', '9999-01-01'),
                                                              (10022, 88000, '2009-10-05', '2014-10-05'),
                                                              (10022, 98000, '2014-10-05', '2019-10-05'),
                                                              (10022, 112000, '2019-10-05', '9999-01-01'),
                                                              (10023, 42000, '2017-07-22', '2020-07-22'),
                                                              (10023, 48000, '2020-07-22', '9999-01-01'),
                                                              (10024, 58000, '2013-01-16', '2017-01-16'),
                                                              (10024, 65000, '2017-01-16', '2021-01-16'),
                                                              (10024, 72000, '2021-01-16', '9999-01-01'),
                                                              (10025, 38000, '2019-04-09', '2022-04-09'),
                                                              (10025, 44000, '2022-04-09', '9999-01-01');

-- Insertar asignaciones de departamentos
INSERT INTO dept_emp (emp_no, dept_no, from_date, to_date) VALUES
                                                               (10001, 'D001', '2010-01-15', '9999-01-01'),
                                                               (10002, 'D002', '2008-03-20', '9999-01-01'),
                                                               (10003, 'D003', '2015-06-10', '9999-01-01'),
                                                               (10004, 'D004', '2012-09-05', '9999-01-01'),
                                                               (10005, 'D005', '2009-11-12', '9999-01-01'),
                                                               (10006, 'D006', '2013-02-28', '9999-01-01'),
                                                               (10007, 'D007', '2016-08-15', '9999-01-01'),
                                                               (10008, 'D004', '2011-04-22', '9999-01-01'),
                                                               (10009, 'D002', '2014-10-08', '9999-01-01'),
                                                               (10010, 'D005', '2010-07-19', '9999-01-01'),
                                                               (10011, 'D004', '2017-01-30', '9999-01-01'),
                                                               (10012, 'D008', '2007-12-10', '9999-01-01'),
                                                               (10013, 'D009', '2018-05-14', '9999-01-01'),
                                                               (10014, 'D006', '2013-09-25', '9999-01-01'),
                                                               (10015, 'D001', '2011-03-08', '9999-01-01'),
                                                               (10016, 'D004', '2014-06-17', '9999-01-01'),
                                                               (10017, 'D004', '2015-11-20', '9999-01-01'),
                                                               (10018, 'D005', '2010-08-30', '9999-01-01'),
                                                               (10019, 'D003', '2014-02-12', '9999-01-01'),
                                                               (10020, 'D001', '2012-05-24', '9999-01-01'),
                                                               (10021, 'D002', '2016-09-18', '9999-01-01'),
                                                               (10022, 'D004', '2009-10-05', '9999-01-01'),
                                                               (10023, 'D002', '2017-07-22', '9999-01-01'),
                                                               (10024, 'D007', '2013-01-16', '9999-01-01'),
                                                               (10025, 'D006', '2019-04-09', '9999-01-01');

-- Insertar gerentes de departamentos
INSERT INTO dept_manager (dept_no, emp_no, from_date, to_date) VALUES
                                                                   ('D001', 10001, '2015-01-15', '9999-01-01'),
                                                                   ('D002', 10002, '2016-03-20', '9999-01-01'),
                                                                   ('D003', 10003, '2018-06-10', '9999-01-01'),
                                                                   ('D004', 10022, '2019-10-05', '9999-01-01'),
                                                                   ('D005', 10005, '2018-11-12', '9999-01-01'),
                                                                   ('D006', 10006, '2020-02-28', '9999-01-01'),
                                                                   ('D007', 10024, '2021-01-16', '9999-01-01'),
                                                                   ('D008', 10012, '2017-12-10', '9999-01-01'),
                                                                   ('D009', 10013, '2018-05-14', '9999-01-01');

select * from departments;
select * from employees;
select * from dept_manager;
select * from dept_emp;
select * from salaries;
select * from titles;


-- SP Y VIEWS

--  ========================================
-- STORED PROCEDURES CRUD PARA EMPLOYEES
-- ========================================

-- Cambiar el delimitador para crear los procedimientos
DELIMITER $$

-- ==================
-- CREATE (Insertar)
-- ==================
CREATE PROCEDURE sp_crear_empleado(
    IN p_emp_no INT,
    IN p_birth_date DATE,
    IN p_first_name VARCHAR(14),
    IN p_last_name VARCHAR(16),
    IN p_gender ENUM('M', 'F'),
    IN p_hire_date DATE
        )
BEGIN
    -- Validar que el empleado no exista
    IF EXISTS (SELECT 1 FROM employees WHERE emp_no = p_emp_no) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El número de empleado ya existe';
END IF;

    -- Insertar el nuevo empleado
INSERT INTO employees (emp_no, birth_date, first_name, last_name, gender, hire_date)
VALUES (p_emp_no, p_birth_date, p_first_name, p_last_name, p_gender, p_hire_date);

SELECT 'Empleado creado exitosamente' AS mensaje;
END$$

-- ==================
-- READ (Consultar)
-- ==================

-- Consultar TODOS los empleados
CREATE PROCEDURE sp_listar_empleados()
BEGIN
SELECT
    emp_no,
    birth_date,
    first_name,
    last_name,
    gender,
    hire_date,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS anios_antiguedad
FROM employees
ORDER BY hire_date DESC;
END$$

-- Consultar UN empleado por ID
CREATE PROCEDURE sp_obtener_empleado(
    IN p_emp_no INT
)
BEGIN
SELECT
    emp_no,
    birth_date,
    first_name,
    last_name,
    gender,
    hire_date,
    TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) AS edad,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS anios_antiguedad
FROM employees
WHERE emp_no = p_emp_no;
END$$

-- Buscar empleados por nombre o apellido
CREATE PROCEDURE sp_buscar_empleado(
    IN p_busqueda VARCHAR(50)
)
BEGIN
SELECT
    emp_no,
    first_name,
    last_name,
    gender,
    hire_date
FROM employees
WHERE first_name LIKE CONCAT('%', p_busqueda, '%')
   OR last_name LIKE CONCAT('%', p_busqueda, '%')
ORDER BY last_name, first_name;
END$$

-- ==================
-- UPDATE (Actualizar)
-- ==================
CREATE PROCEDURE sp_actualizar_empleado(
    IN p_emp_no INT,
    IN p_birth_date DATE,
    IN p_first_name VARCHAR(14),
    IN p_last_name VARCHAR(16),
    IN p_gender ENUM('M', 'F'),
    IN p_hire_date DATE
        )
BEGIN
                    -- Validar que el empleado exista
                    IF NOT EXISTS (SELECT 1 FROM employees WHERE emp_no = p_emp_no) THEN
                        SIGNAL SQLSTATE '45000'
                            SET MESSAGE_TEXT = 'El empleado no existe';
END IF;

                    -- Actualizar los datos
UPDATE employees
SET
    birth_date = p_birth_date,
    first_name = p_first_name,
    last_name = p_last_name,
    gender = p_gender,
    hire_date = p_hire_date
WHERE emp_no = p_emp_no;

SELECT 'Empleado actualizado exitosamente' AS mensaje;
END$$

-- ==================
-- DELETE (Eliminar)
-- ==================
CREATE PROCEDURE sp_eliminar_empleado(
    IN p_emp_no INT
)
BEGIN
                        -- Validar que el empleado exista
                        IF NOT EXISTS (SELECT 1 FROM employees WHERE emp_no = p_emp_no) THEN
                            SIGNAL SQLSTATE '45000'
                                SET MESSAGE_TEXT = 'El empleado no existe';
END IF;

                        -- Eliminar el empleado (las relaciones se eliminan en cascada)
DELETE FROM employees WHERE emp_no = p_emp_no;

SELECT 'Empleado eliminado exitosamente' AS mensaje;
END$$

-- ==========================================
-- STORED PROCEDURES ADICIONALES (ÚTILES)
-- ==========================================

-- Obtener empleados por departamento
CREATE PROCEDURE sp_empleados_por_departamento(
    IN p_dept_no CHAR(4)
)
BEGIN
SELECT
    e.emp_no,
    e.first_name,
    e.last_name,
    e.hire_date,
    d.dept_name,
    de.from_date AS fecha_asignacion
FROM employees e
         INNER JOIN dept_emp de ON e.emp_no = de.emp_no
         INNER JOIN departments d ON de.dept_no = d.dept_no
WHERE de.dept_no = p_dept_no
  AND de.to_date = '9999-01-01'
ORDER BY e.last_name, e.first_name;
END$$

-- Obtener salario actual de un empleado
CREATE PROCEDURE sp_salario_actual(
    IN p_emp_no INT
)
BEGIN
SELECT
    e.emp_no,
    e.first_name,
    e.last_name,
    s.salary,
    s.from_date,
    t.title
FROM employees e
         INNER JOIN salaries s ON e.emp_no = s.emp_no
         LEFT JOIN titles t ON e.emp_no = t.emp_no AND t.to_date IS NULL
WHERE e.emp_no = p_emp_no
  AND s.to_date = '9999-01-01';
END$$

-- Restaurar el delimitador
DELIMITER ;

-- ========================================
-- VISTAS (VIEWS)
-- ========================================

-- Vista 1: Información completa de empleados activos
CREATE VIEW v_empleados_completo AS
SELECT
    e.emp_no,
    e.first_name,
    e.last_name,
    e.gender,
    e.birth_date,
    e.hire_date,
    TIMESTAMPDIFF(YEAR, e.birth_date, CURDATE()) AS edad,
    TIMESTAMPDIFF(YEAR, e.hire_date, CURDATE()) AS anios_antiguedad,
    d.dept_name AS departamento,
    t.title AS cargo_actual,
    s.salary AS salario_actual
FROM employees e
         LEFT JOIN dept_emp de ON e.emp_no = de.emp_no AND de.to_date = '9999-01-01'
         LEFT JOIN departments d ON de.dept_no = d.dept_no
         LEFT JOIN titles t ON e.emp_no = t.emp_no AND t.to_date IS NULL
         LEFT JOIN salaries s ON e.emp_no = s.emp_no AND s.to_date = '9999-01-01';

-- Vista 2: Resumen por departamento
CREATE VIEW v_resumen_departamentos AS
SELECT
    d.dept_no,
    d.dept_name,
    COUNT(de.emp_no) AS total_empleados,
    AVG(s.salary) AS salario_promedio,
    MAX(s.salary) AS salario_maximo,
    MIN(s.salary) AS salario_minimo
FROM departments d
         LEFT JOIN dept_emp de ON d.dept_no = de.dept_no AND de.to_date = '9999-01-01'
         LEFT JOIN salaries s ON de.emp_no = s.emp_no AND s.to_date = '9999-01-01'
GROUP BY d.dept_no, d.dept_name;

-- Vista 3: Gerentes con su información
CREATE VIEW v_gerentes AS
SELECT
    e.emp_no,
    CONCAT(e.first_name, ' ', e.last_name) AS nombre_completo,
    d.dept_name AS departamento,
    dm.from_date AS fecha_nombramiento,
    s.salary AS salario_actual,
    TIMESTAMPDIFF(YEAR, dm.from_date, CURDATE()) AS anios_como_gerente
FROM dept_manager dm
         INNER JOIN employees e ON dm.emp_no = e.emp_no
         INNER JOIN departments d ON dm.dept_no = d.dept_no
         LEFT JOIN salaries s ON e.emp_no = s.emp_no AND s.to_date = '9999-01-01'
WHERE dm.to_date = '9999-01-01';

-- Vista 4: Historial salarial
CREATE VIEW v_historial_salarios AS
SELECT
    e.emp_no,
    CONCAT(e.first_name, ' ', e.last_name) AS nombre_completo,
    s.salary,
    s.from_date,
    s.to_date,
    CASE
        WHEN s.to_date = '9999-01-01' THEN 'Actual'
        ELSE 'Histórico'
        END AS estado
FROM employees e
         INNER JOIN salaries s ON e.emp_no = s.emp_no;

-- Vista 5: Empleados por género y departamento
CREATE VIEW v_empleados_genero_depto AS
SELECT
    d.dept_name,
    e.gender,
    COUNT(*) AS cantidad,
    ROUND(AVG(s.salary), 2) AS salario_promedio
FROM employees e
         INNER JOIN dept_emp de ON e.emp_no = de.emp_no AND de.to_date = '9999-01-01'
         INNER JOIN departments d ON de.dept_no = d.dept_no
         LEFT JOIN salaries s ON e.emp_no = s.emp_no AND s.to_date = '9999-01-01'
GROUP BY d.dept_name, e.gender;

-- ========================================
-- EJEMPLOS DE USO
-- ========================================

-- CREAR un empleado
-- CALL sp_crear_empleado(10026, '1995-05-10', 'Roberto', 'Pérez', 'M', '2024-01-15');

-- LEER todos los empleados
-- CALL sp_listar_empleados();

-- LEER un empleado específico
-- CALL sp_obtener_empleado(10001);

-- BUSCAR empleados
-- CALL sp_buscar_empleado('García');

-- ACTUALIZAR un empleado
-- CALL sp_actualizar_empleado(10026, '1995-05-10', 'Roberto', 'Pérez Gómez', 'M', '2024-01-15');

-- ELIMINAR un empleado
-- CALL sp_eliminar_empleado(10026);

-- Procedimientos adicionales
-- CALL sp_empleados_por_departamento('D004');
-- CALL sp_salario_actual(10001);

-- Consultar vistas
-- SELECT * FROM v_empleados_completo;
-- SELECT * FROM v_resumen_departamentos;
-- SELECT * FROM v_gerentes;
-- SELECT * FROM v_historial_salarios WHERE emp_no = 10001;
-- SELECT * FROM v_empleados_genero_depto;