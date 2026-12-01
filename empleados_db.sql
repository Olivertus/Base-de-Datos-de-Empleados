-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema empleados_db
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema empleados_db
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `empleados_db` DEFAULT CHARACTER SET utf8 ;
USE `empleados_db` ;

-- -----------------------------------------------------
-- Table `empleados_db`.`Departamentos`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `empleados_db`.`Departamentos` ;

CREATE TABLE IF NOT EXISTS `empleados_db`.`Departamentos` (
  `ID_Departamento` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Nombre_Departamento` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`ID_Departamento`),
  UNIQUE INDEX `Nombre_Departamento_UNIQUE` (`Nombre_Departamento` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `empleados_db`.`Empleados`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `empleados_db`.`Empleados` ;

CREATE TABLE IF NOT EXISTS `empleados_db`.`Empleados` (
  `ID_Empleado` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Nombre_Empleado` VARCHAR(120) NOT NULL,
  `Cargo` VARCHAR(100) NOT NULL,
  `Salario` DECIMAL(12,2) NOT NULL,
  `ID_Departamento` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`ID_Empleado`),
  INDEX `fk_Empleados_Departamentos_idx` (`ID_Departamento` ASC) VISIBLE,
  CONSTRAINT `fk_Empleados_Departamentos`
    FOREIGN KEY (`ID_Departamento`)
    REFERENCES `empleados_db`.`Departamentos` (`ID_Departamento`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- Datos de prueba
INSERT INTO `Departamentos` (`Nombre_Departamento`) VALUES
  ('Recursos Humanos'),
  ('Tecnología'),
  ('Ventas');

INSERT INTO `Empleados` (`Nombre_Empleado`, `Cargo`, `Salario`, `ID_Departamento`) VALUES
  ('Ana Gómez',   'Analista de Talento',   3200000.00, 1),
  ('Luis Pérez',  'Desarrollador Backend', 5500000.00, 2),
  ('María Rojas', 'Ejecutiva Comercial',   3800000.00, 3);

-- Consulta de verificación
SELECT e.ID_Empleado, e.Nombre_Empleado, e.Cargo, e.Salario, d.Nombre_Departamento
FROM `Empleados` e
JOIN `Departamentos` d ON d.ID_Departamento = e.ID_Departamento;