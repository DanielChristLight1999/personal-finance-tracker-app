import { Controller, Get } from '@nestjs/common';
import { TransactionsService } from './transactions.service';

@Controller('summary')
export class SummaryController {
  constructor(private readonly transactionsService: TransactionsService) {}

  @Get()
  getSummary() {
    return this.transactionsService.getSummary();
  }
}
