import { Component, } from '@angular/core';
import { FormBuilder, FormGroup, ReactiveFormsModule, Validators } from '@angular/forms';
import { ApiService } from '../services/api.service';
import { NgIf } from '@angular/common';
import { RouterOutlet } from '@angular/router';

@Component({
  selector: 'app-adduser',
  imports: [NgIf, ReactiveFormsModule, RouterOutlet],
  templateUrl: './adduser.component.html',
  styleUrl: './adduser.component.css'
})
export class AdduserComponent {
  registerForm: FormGroup;
  usertype: string = '';
  message: string = '';
  success: boolean | null = null;
  loading = false;

  constructor(private fb: FormBuilder, private apiService: ApiService) {
    this.registerForm = this.fb.group(
      {
        name: ['', Validators.required],
        email: ['', [Validators.required, Validators.email]],
        password: ['', Validators.required],
        password_confirmation: ['', Validators.required],
        usertype: ['']
      },
      { validators: this.passwordMatchValidator }
    );
  }

  onSubmit() {
    if (this.loading) return;

    if (!this.usertype) {
      this.setMessage('Please select account type (Buyer or Seller)', false);
      return;
    }

    if (this.registerForm.invalid) {
      this.registerForm.markAllAsTouched();
      return;
    }

    this.loading = true;
    const formData = this.registerForm.value;

    this.apiService.registerUser(formData).subscribe({
      next: (res) => {
        this.setMessage('User registered successfully!', true);
        this.registerForm.reset();
        this.usertype = '';
        this.loading = false;
      },
      error: (err) => {
        this.setMessage('Registration failed!', false);
        this.loading = false;
      },
    });
  }

  selectUsertype(type: string) {
    this.usertype = type;
    this.registerForm.get('usertype')?.setValue(type);
  }

  setMessage(msg: string, success: boolean) {
    this.message = msg;
    this.success = success;
    setTimeout(() => {
      this.message = '';
      this.success = null;
    }, 3000);
  }

  passwordMatchValidator(form: FormGroup) {
    const pass = form.get('password')?.value;
    const confirm = form.get('password_confirmation')?.value;
    return pass === confirm ? null : { mismatch: true };
  }

}
