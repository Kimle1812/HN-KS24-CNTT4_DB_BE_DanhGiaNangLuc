package vn.rikkei.cinemabox.showtime;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface ShowtimeRepository extends JpaRepository<Showtime, Long> {

    @Override
    @EntityGraph(attributePaths = {"movie", "room"})
    Optional<Showtime> findById(Long id);
}