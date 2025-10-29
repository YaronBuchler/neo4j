
// ======= CONSTRAINTS =======
CREATE CONSTRAINT user_name IF NOT EXISTS FOR (u:USER) REQUIRE u.name IS UNIQUE;
CREATE CONSTRAINT actor_name IF NOT EXISTS FOR (a:ACTOR) REQUIRE a.name IS UNIQUE;
CREATE CONSTRAINT director_name IF NOT EXISTS FOR (d:DIRECTOR) REQUIRE d.name IS UNIQUE;
CREATE CONSTRAINT movie_title IF NOT EXISTS FOR (m:MOVIE) REQUIRE m.Title IS UNIQUE;
CREATE CONSTRAINT series_title IF NOT EXISTS FOR (s:SERIES) REQUIRE s.Title IS UNIQUE;
CREATE CONSTRAINT genre_type IF NOT EXISTS FOR (g:GENRE) REQUIRE g.type IS UNIQUE;

// ======= USERS =======
MERGE (u1:USER {name: "Alice Johnson"})
MERGE (u2:USER {name: "Bob Smith"})
MERGE (u3:USER {name: "Charlie Davis"})
MERGE (u4:USER {name: "Diana Evans"})
MERGE (u5:USER {name: "Ethan White"})
MERGE (u6:USER {name: "Fiona Clark"})
MERGE (u7:USER {name: "George Lewis"})
MERGE (u8:USER {name: "Hannah Walker"})
MERGE (u9:USER {name: "Ian Moore"})
MERGE (u10:USER {name: "Julia Harris"});

// ======= MOVIES =======
MERGE (m1:MOVIE {Title: "Inception"})
MERGE (m2:MOVIE {Title: "Interstellar"})
MERGE (m3:MOVIE {Title: "The Dark Knight"})
MERGE (m4:MOVIE {Title: "Pulp Fiction"})
MERGE (m5:MOVIE {Title: "The Matrix"})
MERGE (m6:MOVIE {Title: "Forrest Gump"})
MERGE (m7:MOVIE {Title: "Fight Club"})
MERGE (m8:MOVIE {Title: "The Godfather"})
MERGE (m9:MOVIE {Title: "Titanic"})
MERGE (m10:MOVIE {Title: "The Shawshank Redemption"});

// ======= SERIES =======
MERGE (s1:SERIES {Title: "Breaking Bad"})
MERGE (s2:SERIES {Title: "Game of Thrones"})
MERGE (s3:SERIES {Title: "Stranger Things"})
MERGE (s4:SERIES {Title: "The Office"})
MERGE (s5:SERIES {Title: "Friends"})
MERGE (s6:SERIES {Title: "The Crown"})
MERGE (s7:SERIES {Title: "The Mandalorian"})
MERGE (s8:SERIES {Title: "House of Cards"})
MERGE (s9:SERIES {Title: "Peaky Blinders"})
MERGE (s10:SERIES {Title: "The Witcher"});

// ======= ACTORS =======
MERGE (a1:ACTOR {name: "Leonardo DiCaprio"})
MERGE (a2:ACTOR {name: "Morgan Freeman"})
MERGE (a3:ACTOR {name: "Keanu Reeves"})
MERGE (a4:ACTOR {name: "Christian Bale"})
MERGE (a5:ACTOR {name: "Tom Hanks"})
MERGE (a6:ACTOR {name: "Samuel L. Jackson"})
MERGE (a7:ACTOR {name: "Brad Pitt"})
MERGE (a8:ACTOR {name: "Bryan Cranston"})
MERGE (a9:ACTOR {name: "Millie Bobby Brown"})
MERGE (a10:ACTOR {name: "Matthew Perry"});

// ======= DIRECTORS =======
MERGE (d1:DIRECTOR {name: "Christopher Nolan"})
MERGE (d2:DIRECTOR {name: "Quentin Tarantino"})
MERGE (d3:DIRECTOR {name: "Lana Wachowski"})
MERGE (d4:DIRECTOR {name: "Robert Zemeckis"})
MERGE (d5:DIRECTOR {name: "Francis Ford Coppola"})
MERGE (d6:DIRECTOR {name: "Steven Spielberg"})
MERGE (d7:DIRECTOR {name: "David Fincher"})
MERGE (d8:DIRECTOR {name: "Vince Gilligan"})
MERGE (d9:DIRECTOR {name: "David Benioff"})
MERGE (d10:DIRECTOR {name: "Peter Morgan"});

// ======= GENRES =======
MERGE (g1:GENRE {type: "Action"})
MERGE (g2:GENRE {type: "Drama"})
MERGE (g3:GENRE {type: "Comedy"})
MERGE (g4:GENRE {type: "Sci-Fi"})
MERGE (g5:GENRE {type: "Crime"});

// ======= RELATIONSHIPS =======
MERGE (a1)-[:ACTED_IN]->(m1)
MERGE (a2)-[:ACTED_IN]->(m10)
MERGE (a3)-[:ACTED_IN]->(m5)
MERGE (a4)-[:ACTED_IN]->(m3)
MERGE (a5)-[:ACTED_IN]->(m6)
MERGE (a6)-[:ACTED_IN]->(m4)
MERGE (a7)-[:ACTED_IN]->(m7)
MERGE (a8)-[:ACTED_IN]->(s1)
MERGE (a9)-[:ACTED_IN]->(s3)
MERGE (a10)-[:ACTED_IN]->(s5);

MERGE (d1)-[:DIRECTED]->(m1)
MERGE (d1)-[:DIRECTED]->(m2)
MERGE (d2)-[:DIRECTED]->(m4)
MERGE (d3)-[:DIRECTED]->(m5)
MERGE (d4)-[:DIRECTED]->(m6)
MERGE (d5)-[:DIRECTED]->(m8)
MERGE (d6)-[:DIRECTED]->(m9)
MERGE (d7)-[:DIRECTED]->(m7)
MERGE (d8)-[:DIRECTED]->(s1)
MERGE (d9)-[:DIRECTED]->(s2)
MERGE (d10)-[:DIRECTED]->(s6);

MERGE (m1)-[:IN_GENRE]->(g4)
MERGE (m2)-[:IN_GENRE]->(g4)
MERGE (m3)-[:IN_GENRE]->(g1)
MERGE (m4)-[:IN_GENRE]->(g5)
MERGE (m5)-[:IN_GENRE]->(g4)
MERGE (m6)-[:IN_GENRE]->(g2)
MERGE (m7)-[:IN_GENRE]->(g5)
MERGE (m8)-[:IN_GENRE]->(g5)
MERGE (m9)-[:IN_GENRE]->(g2)
MERGE (m10)-[:IN_GENRE]->(g2);

MERGE (s1)-[:IN_GENRE]->(g5)
MERGE (s2)-[:IN_GENRE]->(g1)
MERGE (s3)-[:IN_GENRE]->(g4)
MERGE (s4)-[:IN_GENRE]->(g3)
MERGE (s5)-[:IN_GENRE]->(g3)
MERGE (s6)-[:IN_GENRE]->(g2)
MERGE (s7)-[:IN_GENRE]->(g1)
MERGE (s8)-[:IN_GENRE]->(g5)
MERGE (s9)-[:IN_GENRE]->(g5)
MERGE (s10)-[:IN_GENRE]->(g1);

// ======= WATCHED RELATIONSHIPS =======
MERGE (u1)-[:WATCHED {rating: 9.5}]->(m1)
MERGE (u1)-[:WATCHED {rating: 8.7}]->(s1)
MERGE (u2)-[:WATCHED {rating: 9.0}]->(m2)
MERGE (u2)-[:WATCHED {rating: 7.5}]->(s2)
MERGE (u3)-[:WATCHED {rating: 8.2}]->(m3)
MERGE (u3)-[:WATCHED {rating: 9.1}]->(s3)
MERGE (u4)-[:WATCHED {rating: 8.9}]->(m4)
MERGE (u4)-[:WATCHED {rating: 8.0}]->(s4)
MERGE (u5)-[:WATCHED {rating: 9.3}]->(m5)
MERGE (u5)-[:WATCHED {rating: 9.7}]->(s5)
MERGE (u6)-[:WATCHED {rating: 9.1}]->(m6)
MERGE (u7)-[:WATCHED {rating: 8.6}]->(m7)
MERGE (u8)-[:WATCHED {rating: 8.8}]->(m8)
MERGE (u9)-[:WATCHED {rating: 9.4}]->(s9)
MERGE (u10)-[:WATCHED {rating: 9.0}]->(m10);
