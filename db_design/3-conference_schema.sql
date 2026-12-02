PRAGMA foreign_keys = ON;

CREATE TABLE companies (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE attendees (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    company_id INTEGER,
    FOREIGN KEY (company_id) REFERENCES companies(id)
);

CREATE TABLE speakers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

CREATE TABLE sessions (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    track TEXT NOT NULL,
    room TEXT NOT NULL,
    speaker_id INTEGER NOT NULL,
    FOREIGN KEY (speaker_id) REFERENCES speakers(id)
);

CREATE TABLE registrations (
    attendee_id INTEGER NOT NULL,
    session_id TEXT NOT NULL,
    PRIMARY KEY (attendee_id, session_id),
    FOREIGN KEY (attendee_id) REFERENCES attendees(id),
    FOREIGN KEY (session_id) REFERENCES sessions(id)
);

INSERT INTO companies (name)
SELECT DISTINCT company_name
FROM conference_registrations_flat;

INSERT INTO attendees (id, name, email, company_id)
SELECT DISTINCT conference_registrations_flat.attendee_id,
       conference_registrations_flat.attendee_name,
       conference_registrations_flat.attendee_email,
       companies.id
FROM conference_registrations_flat
INNER JOIN companies ON companies.name = conference_registrations_flat.company_name;

INSERT INTO speakers (name, email)
SELECT DISTINCT speaker_name, speaker_email
FROM conference_registrations_flat;

INSERT INTO sessions (id, title, track, room, speaker_id)
SELECT DISTINCT conference_registrations_flat.session_id,
       conference_registrations_flat.session_title,
       conference_registrations_flat.track_name,
       conference_registrations_flat.room_name,
       speakers.id
FROM conference_registrations_flat
INNER JOIN speakers ON speakers.email = conference_registrations_flat.speaker_email;

INSERT INTO registrations (attendee_id, session_id)
SELECT attendee_id, session_id
FROM conference_registrations_flat;
