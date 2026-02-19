import { Module } from '@nestjs/common';
import { TransactionsController } from './transactions.controller';
import { SummaryController } from './summary.controller';
import { TransactionsService } from './transactions.service';

@Module({
  controllers: [TransactionsController, SummaryController],
  providers: [TransactionsService],
})
export class TransactionsModule {}
