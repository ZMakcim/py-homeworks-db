
--исполнители
INSERT INTO artist (name) 
VALUES 
    ('The Beatles'),
    ('Michael Jackson'),
    ('Madonna'),
    ('Elvis Presley')
;

--жанры
INSERT INTO style (name) 
VALUES 
    ('Rock'),
    ('Pop'),
    ('Jazz')
;

--исполнитель-жанр
INSERT INTO style_artist (style_id, artist_id) 
VALUES 
    (1, 1), 
    (2, 2),  
    (2, 3), 
    (1, 4)   
;

--альбомы
INSERT INTO album (name, release_year) 
VALUES 
    ('Abbey Road', 1969),
    ('Thriller', 1982),
    ('Like a Prayer', 1989),
    ('Future Nostalgia', 2020),
    ('After Hours', 2020),
    ('Fine Line', 2019)
;

--исполнитель-альбом
INSERT INTO album_artist (artist_id, album_id) 
VALUES 
    (1, 1),  
    (2, 2),  
    (3, 3)   
;

--треки
INSERT INTO track (name, duration, album_id) 
VALUES 
    ('Come Together', 259, 1),
    ('Something', 188, 1),
    ('Here Comes the Sun', 185, 1),
    ('Oh! Darling', 207, 1),
    ('Billie Jean', 294, 2),
    ('Beat It', 258, 2),
    ('Thriller', 357, 2),
    ('Wanna Be Startin'' Somethin''', 363, 2),
    ('Like a Prayer', 341, 3),
    ('Express Yourself', 275, 3),
    ('Don''t Start Now', 223, 4),
    ('Blinding Lights', 200, 5),
    ('Watermelon Sugar', 174, 6);
;

--сборник
INSERT INTO collection (name, release_year) 
VALUES 
    ('Greatest Hits of the 80s', 1990),
    ('Rock Classics', 2005),
    ('Pop Anthems', 2015),
    ('Legends Forever', 2020)
;

--сборники-треки
INSERT INTO collection_track (collection_id, track_id) 
VALUES 
    (1, 5),  
    (1, 6),  
    (1, 7), 
    (1, 9), 
	(2, 1),  
    (2, 2), 
    (2, 3), 
    (3, 5), 
    (3, 9),  
    (3, 10), 
    (3, 11), 
    (4, 1),  
    (4, 5),  
    (4, 7),  
    (4, 9)   
;




