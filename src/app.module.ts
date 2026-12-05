import { Module } from '@nestjs/common';
import { AuthModule } from './auth/auth.module';
import { HealthController } from './health/health.controller';
import { ImagesModule } from './images/images.module';
import { NotificationsModule } from './notifications/notifications.module';
import { PrismaModule } from './prisma/prisma.module';
import { S3Module } from './s3/s3.module';

@Module({
  controllers: [HealthController],
  imports: [PrismaModule, S3Module, AuthModule, NotificationsModule, ImagesModule],
})
export class AppModule {}
