import { NgIf } from '@angular/common';
import { HttpClient } from '@angular/common/http';
import { Component } from '@angular/core';
import { FormBuilder, FormGroup, ReactiveFormsModule } from '@angular/forms';
import { RouterOutlet } from '@angular/router';

@Component({
  selector: 'app-addexpense',
  imports: [RouterOutlet, ReactiveFormsModule, NgIf],
  templateUrl: './addexpense.component.html',
  styleUrl: './addexpense.component.css'
})
export class AddexpenseComponent {

  expenseForm: FormGroup;
  successMessage = '';
  errorMessage = '';
  loading = false;

  constructor(private fb: FormBuilder, private http: HttpClient) {
    this.expenseForm = this.fb.group({
      expense_date: [''],
      title: [''],
      payment_method: [''],
      added_by: [''],
      amount: ['']
    });
  }

  onSubmit() {
    this.loading = true;
    const formData = this.expenseForm.value;

    this.http.post('http://localhost:3000/api/admin/add/expanse', formData).subscribe({
      next: (res: any) => {
        this.successMessage = res.message;
        this.errorMessage = '';
        this.expenseForm.reset();
        this.loading = false;
      },
      error: (err) => {
        this.errorMessage = 'Failed to submit expense';
        this.successMessage = '';
        this.loading = false;
      }
    });
  }



}
