-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema cursos
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema cursos
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `cursos` DEFAULT CHARACTER SET utf8 ;
USE `cursos` ;

-- -----------------------------------------------------
-- Table `cursos`.`estudiantes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `cursos`.`estudiantes` (
  `id_estudiante` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `edad` INT NULL,
  PRIMARY KEY (`id_estudiante`),
  UNIQUE INDEX `id_estudiante_UNIQUE` (`id_estudiante` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `cursos`.`cursos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `cursos`.`cursos` (
  `id_cursos` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `duracion` VARCHAR(45) NULL,
  PRIMARY KEY (`id_cursos`),
  UNIQUE INDEX `id_cursos_UNIQUE` (`id_cursos` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `cursos`.`inscripciones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `cursos`.`inscripciones` (
  `cursos_id_cursos` INT NOT NULL,
  `estudiantes_id_estudiante` INT NOT NULL,
  PRIMARY KEY (`cursos_id_cursos`, `estudiantes_id_estudiante`),
  INDEX `fk_cursos_has_estudiantes_estudiantes1_idx` (`estudiantes_id_estudiante` ASC) VISIBLE,
  INDEX `fk_cursos_has_estudiantes_cursos_idx` (`cursos_id_cursos` ASC) VISIBLE,
  CONSTRAINT `fk_cursos_has_estudiantes_cursos`
    FOREIGN KEY (`cursos_id_cursos`)
    REFERENCES `cursos`.`cursos` (`id_cursos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_cursos_has_estudiantes_estudiantes1`
    FOREIGN KEY (`estudiantes_id_estudiante`)
    REFERENCES `cursos`.`estudiantes` (`id_estudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
