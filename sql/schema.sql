-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema ev_charging_db
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `ev_charging_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `ev_charging_db` ;

-- -----------------------------------------------------
-- Table `ev_charging_db`.`users`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`users` (
  `UserID` INT NOT NULL,
  `U_Name` VARCHAR(50) NULL DEFAULT NULL,
  `ContactNo` VARCHAR(15) NULL DEFAULT NULL,
  PRIMARY KEY (`UserID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`metrostation`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`metrostation` (
  `StationID` INT NOT NULL,
  `Location` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`StationID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`charger`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`charger` (
  `ChargerID` INT NOT NULL,
  `StationID` INT NOT NULL,
  `ChargingSpeed` INT NULL DEFAULT NULL,
  PRIMARY KEY (`ChargerID`),
  CONSTRAINT `charger_ibfk_1`
    FOREIGN KEY (`StationID`)
    REFERENCES `ev_charging_db`.`metrostation` (`StationID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `StationID` ON `ev_charging_db`.`charger` (`StationID` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`booking`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`booking` (
  `BookingID` INT NOT NULL,
  `UserID` INT NOT NULL,
  `ChargerID` INT NOT NULL,
  `StartTime` DATETIME NULL DEFAULT NULL,
  `EndTime` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`BookingID`),
  CONSTRAINT `booking_ibfk_1`
    FOREIGN KEY (`UserID`)
    REFERENCES `ev_charging_db`.`users` (`UserID`),
  CONSTRAINT `booking_ibfk_2`
    FOREIGN KEY (`ChargerID`)
    REFERENCES `ev_charging_db`.`charger` (`ChargerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `UserID` ON `ev_charging_db`.`booking` (`UserID` ASC) VISIBLE;

CREATE INDEX `ChargerID` ON `ev_charging_db`.`booking` (`ChargerID` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`chargingsession`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`chargingsession` (
  `SessionID` INT NOT NULL,
  `BookingID` INT NOT NULL,
  `StartTime` DATETIME NULL DEFAULT NULL,
  `EndTime` DATETIME NULL DEFAULT NULL,
  `TotalCost` INT NULL DEFAULT NULL,
  PRIMARY KEY (`SessionID`),
  CONSTRAINT `chargingsession_ibfk_1`
    FOREIGN KEY (`BookingID`)
    REFERENCES `ev_charging_db`.`booking` (`BookingID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `BookingID` ON `ev_charging_db`.`chargingsession` (`BookingID` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`ebike`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`ebike` (
  `VehicleID` INT NOT NULL,
  `UserID` INT NOT NULL,
  PRIMARY KEY (`VehicleID`),
  CONSTRAINT `ebike_ibfk_1`
    FOREIGN KEY (`UserID`)
    REFERENCES `ev_charging_db`.`users` (`UserID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `UserID` ON `ev_charging_db`.`ebike` (`UserID` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`technician`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`technician` (
  `TechnicianID` INT NOT NULL,
  `T_Name` VARCHAR(50) NULL DEFAULT NULL,
  `Skills` VARCHAR(50) NULL DEFAULT NULL,
  `AvailabilityStatus` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`TechnicianID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`maintained`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`maintained` (
  `StationID` INT NOT NULL,
  `TechnicianID` INT NOT NULL,
  CONSTRAINT `maintained_ibfk_1`
    FOREIGN KEY (`StationID`)
    REFERENCES `ev_charging_db`.`metrostation` (`StationID`),
  CONSTRAINT `maintained_ibfk_2`
    FOREIGN KEY (`TechnicianID`)
    REFERENCES `ev_charging_db`.`technician` (`TechnicianID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `StationID` ON `ev_charging_db`.`maintained` (`StationID` ASC) VISIBLE;

CREATE INDEX `TechnicianID` ON `ev_charging_db`.`maintained` (`TechnicianID` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`payment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`payment` (
  `PaymentID` INT NOT NULL,
  `BookingID` INT NOT NULL,
  PRIMARY KEY (`PaymentID`),
  CONSTRAINT `payment_ibfk_1`
    FOREIGN KEY (`BookingID`)
    REFERENCES `ev_charging_db`.`booking` (`BookingID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `BookingID` ON `ev_charging_db`.`payment` (`BookingID` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`serviceplan`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`serviceplan` (
  `PlanID` INT NOT NULL,
  `PlanName` VARCHAR(50) NULL DEFAULT NULL,
  `PlanType` VARCHAR(50) NULL DEFAULT NULL,
  `Price` INT NULL DEFAULT NULL,
  `EnergyLimit` INT NULL DEFAULT NULL,
  PRIMARY KEY (`PlanID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `ev_charging_db`.`subscription`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ev_charging_db`.`subscription` (
  `SubscriptionID` INT NOT NULL,
  `UserID` INT NOT NULL,
  `PlanID` INT NOT NULL,
  `SubscriptionStartDate` DATE NULL DEFAULT NULL,
  `SubscriptionEndDate` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`SubscriptionID`),
  CONSTRAINT `subscription_ibfk_1`
    FOREIGN KEY (`UserID`)
    REFERENCES `ev_charging_db`.`users` (`UserID`),
  CONSTRAINT `subscription_ibfk_2`
    FOREIGN KEY (`PlanID`)
    REFERENCES `ev_charging_db`.`serviceplan` (`PlanID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `UserID` ON `ev_charging_db`.`subscription` (`UserID` ASC) VISIBLE;

CREATE INDEX `PlanID` ON `ev_charging_db`.`subscription` (`PlanID` ASC) VISIBLE;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;




