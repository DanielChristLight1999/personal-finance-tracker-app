import {
  IsString,
  IsNotEmpty,
  IsNumber,
  IsPositive,
  IsIn,
  IsDateString,
  IsOptional,
} from 'class-validator';
import type { TransactionType } from '../transaction.interface';

export class CreateTransactionDto {
  @IsString()
  @IsNotEmpty()
  title: string;

  @IsNumber()
  @IsPositive()
  amount: number;

  @IsIn(['income', 'expense'])
  type: TransactionType;

  @IsString()
  @IsNotEmpty()
  category: string;

  @IsDateString()
  date: string;

  @IsOptional()
  @IsString()
  note?: string;
}
