-- CreateTable
CREATE TABLE "User" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "email" TEXT NOT NULL,
    "hash" TEXT NOT NULL,
    "role" TEXT NOT NULL DEFAULT 'member',
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- CreateTable
CREATE TABLE "Session" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "userId" INTEGER NOT NULL,
    "token" TEXT NOT NULL,
    CONSTRAINT "Session_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Monster" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "ownerId" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "size" TEXT NOT NULL,
    "ac" TEXT NOT NULL,
    "hp" TEXT NOT NULL,
    "speed" TEXT NOT NULL,
    "strength" INTEGER NOT NULL,
    "dexterity" INTEGER NOT NULL,
    "constitution" INTEGER NOT NULL,
    "intelligence" INTEGER NOT NULL,
    "wisdom" INTEGER NOT NULL,
    "charisma" INTEGER NOT NULL,
    "skills" TEXT,
    "senses" TEXT NOT NULL,
    "saves" TEXT,
    "languages" TEXT NOT NULL DEFAULT '--',
    "challenge" TEXT NOT NULL,
    "proficiencyBonus" INTEGER NOT NULL,
    "damageImmunities" TEXT,
    "conditionImmunities" TEXT,
    "damageResistances" TEXT,
    "damageVulnerabilities" TEXT,
    CONSTRAINT "Monster_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "MonsterAttack" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "ownerId" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "range" TEXT NOT NULL,
    "attackBonus" INTEGER NOT NULL,
    "onHit" TEXT NOT NULL,
    "onMiss" TEXT,
    CONSTRAINT "MonsterAttack_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "MonsterAbility" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "ownerId" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    CONSTRAINT "MonsterAbility_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "_MonsterToMonsterAttack" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,
    CONSTRAINT "_MonsterToMonsterAttack_A_fkey" FOREIGN KEY ("A") REFERENCES "Monster" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "_MonsterToMonsterAttack_B_fkey" FOREIGN KEY ("B") REFERENCES "MonsterAttack" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "_MonsterToMonsterAbility" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,
    CONSTRAINT "_MonsterToMonsterAbility_A_fkey" FOREIGN KEY ("A") REFERENCES "Monster" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "_MonsterToMonsterAbility_B_fkey" FOREIGN KEY ("B") REFERENCES "MonsterAbility" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE INDEX "Session_userId_idx" ON "Session"("userId");

-- CreateIndex
CREATE INDEX "Monster_ownerId_idx" ON "Monster"("ownerId");

-- CreateIndex
CREATE INDEX "MonsterAttack_ownerId_idx" ON "MonsterAttack"("ownerId");

-- CreateIndex
CREATE INDEX "MonsterAbility_ownerId_idx" ON "MonsterAbility"("ownerId");

-- CreateIndex
CREATE UNIQUE INDEX "_MonsterToMonsterAttack_AB_unique" ON "_MonsterToMonsterAttack"("A", "B");

-- CreateIndex
CREATE INDEX "_MonsterToMonsterAttack_B_index" ON "_MonsterToMonsterAttack"("B");

-- CreateIndex
CREATE UNIQUE INDEX "_MonsterToMonsterAbility_AB_unique" ON "_MonsterToMonsterAbility"("A", "B");

-- CreateIndex
CREATE INDEX "_MonsterToMonsterAbility_B_index" ON "_MonsterToMonsterAbility"("B");
