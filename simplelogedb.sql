-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mar. 10 fév. 2026 à 23:36
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `simplelogedb`
--

-- --------------------------------------------------------

--
-- Structure de la table `locataire`
--

CREATE TABLE `locataire` (
  `id` varchar(255) NOT NULL,
  `logement_id` varchar(255) DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL,
  `telephone` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `locataire`
--

INSERT INTO `locataire` (`id`, `logement_id`, `nom`, `telephone`) VALUES
('2df34578-47d7-484d-b362-1c2417071a07', '0222f297-7284-46fe-a9c0-fcdc8143c75c', 'Samy', '690642527'),
('d4abd69c-476c-4fb3-a970-dbdfe5b13cbe', 'c767cc4b-12f2-4c51-b0e6-0a34445b7d0d', 'Bodio', '678999098');

-- --------------------------------------------------------

--
-- Structure de la table `logement`
--

CREATE TABLE `logement` (
  `loyer` int(11) NOT NULL,
  `statut` tinyint(4) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `id` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `logement`
--

INSERT INTO `logement` (`loyer`, `statut`, `adresse`, `code`, `id`) VALUES
(1200, 1, 'Adresse', 'Appart', '0222f297-7284-46fe-a9c0-fcdc8143c75c'),
(3000, 1, 'Douala', 'Appart4', '890d67e0-236b-4580-94d2-2b94172375da'),
(3000, 1, 'Ville', 'SamPart', 'c767cc4b-12f2-4c51-b0e6-0a34445b7d0d');

-- --------------------------------------------------------

--
-- Structure de la table `paiement`
--

CREATE TABLE `paiement` (
  `montant` int(11) NOT NULL,
  `statut` tinyint(4) DEFAULT NULL,
  `mois` datetime(6) DEFAULT NULL,
  `id` varchar(255) NOT NULL,
  `logement_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `paiement`
--

INSERT INTO `paiement` (`montant`, `statut`, `mois`, `id`, `logement_id`) VALUES
(1200, 0, '2026-02-10 22:08:59.000000', '3a720230-51aa-407f-b064-2d6709341383', '0222f297-7284-46fe-a9c0-fcdc8143c75c'),
(3000, 1, '2026-02-10 22:10:45.000000', '5358040d-1f14-4647-96fc-423d849f84e9', 'c767cc4b-12f2-4c51-b0e6-0a34445b7d0d');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

CREATE TABLE `utilisateur` (
  `email` varchar(255) DEFAULT NULL,
  `id` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `locataire`
--
ALTER TABLE `locataire`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKnou8yd69e8oq4pf716pn63k36` (`logement_id`);

--
-- Index pour la table `logement`
--
ALTER TABLE `logement`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKqv89w5yojwg7yjdivxfqt4f6j` (`logement_id`);

--
-- Index pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD PRIMARY KEY (`id`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `locataire`
--
ALTER TABLE `locataire`
  ADD CONSTRAINT `FK6nhsa93uqni2vi8rytrpt8vue` FOREIGN KEY (`logement_id`) REFERENCES `logement` (`id`);

--
-- Contraintes pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD CONSTRAINT `FK330btb4j3n2tyne38q2uvr2t4` FOREIGN KEY (`logement_id`) REFERENCES `logement` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
