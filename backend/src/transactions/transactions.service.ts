import { Injectable, NotFoundException } from '@nestjs/common';
import { randomUUID } from 'crypto';
import { CreateTransactionDto } from './dto/create-transaction.dto';
import { UpdateTransactionDto } from './dto/update-transaction.dto';
import { Transaction } from './transaction.interface';

@Injectable()
export class TransactionsService {
  // In-memory store. This will reset when the server restarts
  private readonly transactions: Transaction[] = [];

  findAll(): Transaction[] {
    return [...this.transactions].sort(
      (a, b) => new Date(b.date).getTime() - new Date(a.date).getTime(),
    );
  }

  findOne(id: string): Transaction {
    const transaction = this.transactions.find((t) => t.id === id);
    if (!transaction) {
      throw new NotFoundException(`Transaction with id "${id}" not found`);
    }
    return transaction;
  }

  create(createTransactionDto: CreateTransactionDto): Transaction {
    const transaction: Transaction = {
      id: randomUUID(),
      ...createTransactionDto,
    };
    this.transactions.push(transaction);
    return transaction;
  }

  update(
    id: string,
    updateTransactionDto: UpdateTransactionDto,
  ): Transaction {
    const index = this.transactions.findIndex((t) => t.id === id);
    if (index === -1) {
      throw new NotFoundException(`Transaction with id "${id}" not found`);
    }
    this.transactions[index] = {
      ...this.transactions[index],
      ...updateTransactionDto,
    };
    return this.transactions[index];
  }

  remove(id: string): void {
    const index = this.transactions.findIndex((t) => t.id === id);
    if (index === -1) {
      throw new NotFoundException(`Transaction with id "${id}" not found`);
    }
    this.transactions.splice(index, 1);
  }

  getSummary() {
    const totalIncome = this.transactions
      .filter((t) => t.type === 'income')
      .reduce((sum, t) => sum + t.amount, 0);

    const totalExpenses = this.transactions
      .filter((t) => t.type === 'expense')
      .reduce((sum, t) => sum + t.amount, 0);

    return {
      totalIncome,
      totalExpenses,
      netBalance: totalIncome - totalExpenses,
    };
  }
}
