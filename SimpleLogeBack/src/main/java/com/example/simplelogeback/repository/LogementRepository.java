package com.example.simplelogeback.repository;

import com.example.simplelogeback.entity.Logement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LogementRepository extends JpaRepository<Logement, String> {
}
