import { CommonModule, NgFor, NgIf } from '@angular/common';
import { HttpClient } from '@angular/common/http';
import { Component } from '@angular/core';
import { FormBuilder, FormGroup, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { Router, RouterOutlet } from '@angular/router';
import { ApiService } from '../services/api.service';

@Component({
  selector: 'app-expense',
  imports: [RouterOutlet, ReactiveFormsModule, NgIf, NgFor, CommonModule, FormsModule],
  templateUrl: './expense.component.html',
  styleUrl: './expense.component.css'
})
export class ExpenseComponent {

  expenses: any[] = [];
  searchTerm: string = '';
  loading = false;
  errorMessage = '';

  constructor(private expenseService: ApiService, private router: Router) { }

  ngOnInit(): void {
    this.fetchExpenses();
  }

  get filteredExpenses(): any[] {
    if (!this.searchTerm) return this.expenses;

    const term = this.searchTerm.toLowerCase();
    return this.expenses.filter(expense =>
      (expense.title && expense.title.toLowerCase().includes(term)) ||
      (expense.added_by && expense.added_by.toLowerCase().includes(term)) ||
      (expense.expense_date && expense.expense_date.toLowerCase().includes(term))
    );
  }

  fetchExpenses(): void {
    this.loading = true;
    this.expenseService.getExpenses().subscribe({
      next: (response) => {
        if (response.status) {
          this.expenses = response.data;
        } else {
          this.errorMessage = 'Failed to fetch expenses.';
        }
        this.loading = false;
      },
      error: () => {
        this.errorMessage = 'Server error. Please try again later.';
        this.loading = false;
      }
    });
  }

  gotoAddExpense() {
    this.router.navigate(['/addexpense',]);
  }

}
