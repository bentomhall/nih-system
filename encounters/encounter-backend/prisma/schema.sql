PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL;

-- authentication and sessions

CREATE TABLE users (
  id INTEGER PRIMARY KEY,
  username TEXT NOT NULL UNIQUE CHECK (length(username) > 3),
  role TEXT NOT NULL DEFAULT 'member' CHECK (role IN (`admin`, `member`)),
  hash TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%SZ', 'now'))
) STRICT;

CREATE TABLE sessions (
  id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL,
  token TEXT NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) STRICT;

CREATE INDEX idx_sessions_user_id ON sessions(user_id);

-- Monster (id, name, type, size, ac, hp, speed, str, dex, con, int, wis, cha, skills, senses, languages, challenge, proficiency bonus, di, ci, dr, dv, owner_id)

CREATE TABLE monster (
  id INTEGER PRIMARY KEY, 
  name TEXT NOT NULL, 
  owner_id INTEGER, 
  type TEXT NOT NULL, 
  size TEXT NOT NULL, 
  ac TEXT NOT NULL, 
  hp TEXT NOT NULL, 
  speed TEXT NOT NULL, 
  strength TEXT NOT NULL, 
  dexterity TEXT NOT NULL, 
  constitution TEXT NOT NULL, 
  intelligence TEXT NOT NULL, 
  wisdom TEXT NOT NULL, 
  charisma TEXT NOT NULL, 
  skills TEXT, 
  senses TEXT NOT NULL, 
  saves TEXT,
  languages TEXT DEFAULT '--', 
  challenge TEXT NOT NULL, 
  proficiency_bonus TEXT NOT NULL, 
  di TEXT, 
  ci TEXT, 
  dr TEXT, 
  dv TEXT,
  FOREIGN KEY (owner_id) REFERENCES users(id) ON DELETE CASCADE
) STRICT;

CREATE INDEX idx_monster_owner_id ON monster(owner_id);

-- Monster Attack (id, name, type, range, atk, hit, miss, owner_id)
CREATE TABLE monster_attacks (
  id INTEGER PRIMARY KEY,
  owner_id INTEGER,
  name TEXT NOT NULL,
  type TEXT NOT NULL,
  range TEXT NOT NULL,
  atk TEXT NOT NULL,
  hit TEXT NOT NULL,
  miss TEXT,
  FOREIGN KEY (owner_id) REFERENCES users(id) ON DELETE CASCADE
) STRICT;

CREATE INDEX idx_monster_attack_owner_id ON monster_attack(owner_id);

-- Monster Action (id, name, type, text, owner_id)
CREATE TABLE monster_action (
  id INTEGER PRIMARY KEY,
  owner_id INTEGER,
  name TEXT NOT NULL,
  type TEXT NOT NULL,
  action_text TEXT NOT NULL,
  FOREIGN KEY (owner_id) REFERENCES users(id) ON DELETE CASCADE
) STRICT;

CREATE INDEX idx_monster_action_owner_id ON monster_action(owner_id);