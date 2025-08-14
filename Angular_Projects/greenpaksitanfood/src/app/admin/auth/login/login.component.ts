import { Component } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../services/api.service';
import { Router, RouterOutlet } from '@angular/router';
import { CommonModule, NgIf } from '@angular/common';

@Component({
  selector: 'app-login',
  imports: [FormsModule, CommonModule, RouterOutlet],
  templateUrl: './login.component.html',
  styleUrl: './login.component.css'
})
export class LoginComponent {
  email: string = '';
  password: string = '';
  errorMessage: string = '';
  successMessage: string = '';

  constructor(private apiService: ApiService, private router: Router) { }

  // this is simple (with circlar progress indicator)
  // onLogin() {
  //   const payload = {
  //     email: this.email,
  //     password: this.password,
  //   };

  //   this.apiService.login(payload).subscribe(
  //     (res: any) => {
  //       if (res.admindet.success) {
  //         this.successMessage = res.admindet.message;

  //         // ✅ Navigate to accRec after successful login
  //         this.router.navigate(['/accRec']);
  //       } else {
  //         this.errorMessage = res.admindet.message;
  //       }
  //     },
  //     (err) => {
  //       console.error(err);
  //       this.errorMessage = 'Something went wrong. Please try again.';
  //     }
  //   );
  // }

  //this is with circular progress indicator

  loading: boolean = false; // Add this in your component

  onLogin() {
    const payload = {
      email: this.email,
      password: this.password,
    };

    this.loading = true; // Show spinner

    this.apiService.login(payload).subscribe(
      (res: any) => {
        this.loading = false; // Hide spinner

        if (res.admindet.success) {
          this.successMessage = res.admindet.message;

          // ✅ Navigate after successful login
          this.router.navigate(['/home']);
        } else {
          this.errorMessage = res.admindet.message;
        }
      },
      (err) => {
        this.loading = false; // Hide spinner on error
        console.error(err);
        this.errorMessage = 'Something went wrong. Please try again.';
      }
    );
  }

}
