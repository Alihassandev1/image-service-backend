import { Controller, Get } from '@nestjs/common';

// Used by the ALB health check: GET /api/health
@Controller('health')
export class HealthController {
  @Get()
  ok() {
    return { status: 'ok' };
  }
}
