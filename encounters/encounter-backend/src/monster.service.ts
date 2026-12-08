import { Injectable } from '@nestjs/common';
import { PrismaService } from './prisma.service.js';
import { Monster } from '../prisma/src/generated/prisma/client.js';

@Injectable()
export class MonsterService {
  constructor(private readonly db: PrismaService) {}

  async monstersForUser(userId: number): Promise<Monster[]> {
    return this.db.monster.findMany({
      where: { ownerId: userId },
      include: {
        abilities: true,
        attacks: true
      }
    })
  }
}
