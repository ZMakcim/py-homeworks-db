-- жанры
INSERT INTO style (name) VALUES 
    ('Rock'), 
    ('Pop'), 
    ('Electronic'),
    ('Hip-Hop'),
    ('Jazz');

-- артисты
INSERT INTO artist (name) VALUES 
    ('Queen'), 
    ('Michael Jackson'), 
    ('Daft Punk'), 
    ('Nirvana'),
    ('Eminem'),
    ('Madonna'),
    ('Metallica'),
    ('The Beatles');

-- артист-жанр
INSERT INTO style_artist (style_id, artist_id) VALUES 
    (1, 1), 
    (1, 4),  
    (1, 7), 
    (2, 2),  
    (2, 6), 
    (3, 3),  
    (4, 5), 
    (5, 2),  
    (2, 3), 
    (1, 8); 

-- альбомы
INSERT INTO album (name, release_year) VALUES 
    ('Greatest Hits', 1981),      
    ('Thriller', 1982),           
    ('Discovery', 2001),          
    ('Nevermind', 1991),          
    ('The Eminem Show', 2018),    
    ('Like a Prayer', 1989),
    ('Metallica', 1991),
    ('Abbey Road', 1969),
    ('Random Access Memories', 2020),
    ('The Wall', 1979);

-- артист-альбом
INSERT INTO album_artist (artist_id, album_id) VALUES 
    (1, 1),   
    (2, 2),   
    (3, 3),   
    (4, 4),   
    (5, 5),   
    (6, 6),   
    (7, 7),   
    (8, 8),   
    (3, 9),   
    (1, 10);  

-- треки
INSERT INTO track (name, duration, album_id) VALUES 
    ('Bohemian Rhapsody', 355, 1),
    ('We Will Rock You', 121, 1),
    ('We Are The Champions', 180, 1),
    ('Thriller', 357, 2),
    ('Beat It', 258, 2),
    ('Billie Jean', 294, 2),
    ('One More Time', 320, 3),
    ('Harder Better Faster Stronger', 224, 3),
    ('Digital Love', 298, 3),
    ('Smells Like Teen Spirit', 302, 4),
    ('Come As You Are', 218, 4),
    ('Without Me', 290, 5),
    ('Stan', 404, 5),
    ('Lose Yourself', 326, 5),
    ('Like a Prayer', 335, 6),
    ('Express Yourself', 277, 6),
    ('Enter Sandman', 331, 7),
    ('The Unforgiven', 386, 7),
    ('Come Together', 259, 8),
    ('Something', 183, 8),
    ('Here Comes the Sun', 185, 8),
    ('Get Lucky', 367, 9),
    ('Lose Yourself to Dance', 333, 9),
    ('Another One Bites the Dust', 216, 10),
    ('Under Pressure', 248, 10),
    ('My Heart Will Go On', 301, 2),   
    ('My Girl', 205, 6);

-- сборники
INSERT INTO collection (name, release_year) VALUES 
    ('Best of 80s', 1990),
    ('Rock Classics', 2000),
    ('Dance Hits', 2010),
    ('Millennium Hits', 2000),
    ('Top 100 Songs', 2020),
    ('Greatest Rock Ballads', 2021),
    ('Summer Hits', 2019),
    ('Timeless Classics', 2018);

-- треки-сборники
INSERT INTO collection_track (collection_id, track_id) VALUES 
    (1, 1),   
    (1, 4),  
    (1, 5), 
    (1, 6),  
    (2, 1),   
    (2, 2),   
    (2, 10),  
    (2, 17),  
    (3, 7),  
    (3, 8),   
    (3, 9), 
    (3, 24), 
    (4, 7),  
    (4, 13),  
    (4, 15), 
    (4, 16), 
    (5, 1),  
    (5, 4),  
    (5, 15), 
    (5, 20), 
    (6, 1),   
    (6, 10),  
    (6, 18),  
    (6, 21),  
    (7, 5),   
    (7, 7),   
    (7, 24),  
    (7, 14),  
    (8, 1),  
    (8, 4),  
    (8, 20),  
    (8, 25),
    (1, 26), 
    (1, 27);


