-- Таблица жанров
CREATE TABLE style (
    style_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Таблица исполнителей
CREATE TABLE artist (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL
);

-- Таблица альбомов
CREATE TABLE album (
    album_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

-- Таблица треков 
CREATE TABLE track (
    track_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    duration INTEGER CHECK (duration > 0),
    album_id INTEGER NOT NULL REFERENCES album(album_id) ON DELETE CASCADE
);

-- Таблица сборников
CREATE TABLE collection (
    collection_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

-- Связь исполнителей с жанрами (многие ко многим)
CREATE TABLE style_artist (
    style_id INTEGER NOT NULL REFERENCES style(style_id) ON DELETE CASCADE,
    artist_id INTEGER NOT NULL REFERENCES artist(artist_id) ON DELETE CASCADE,
    PRIMARY KEY (style_id, artist_id)
);

-- Связь исполнителей с альбомами (многие ко многим)
CREATE TABLE album_artist (
    artist_id INTEGER NOT NULL REFERENCES artist(artist_id) ON DELETE CASCADE,
    album_id INTEGER NOT NULL REFERENCES album(album_id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, album_id)
);

-- Связь сборников с треками (многие ко многим)
CREATE TABLE collection_track (
    collection_id INTEGER NOT NULL REFERENCES collection(collection_id) ON DELETE CASCADE,
    track_id INTEGER NOT NULL REFERENCES track(track_id) ON DELETE CASCADE,
    PRIMARY KEY (collection_id, track_id)
);
