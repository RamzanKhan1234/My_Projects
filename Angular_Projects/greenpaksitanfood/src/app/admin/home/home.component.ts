import { Component } from '@angular/core';
import { Router, RouterOutlet } from '@angular/router';

@Component({
  selector: 'app-home',
  imports: [RouterOutlet],
  templateUrl: './home.component.html',
  styleUrl: './home.component.css'
})
export class HomeComponent {
  constructor(private router: Router) { }

  goToAddNewUser() {
    this.router.navigate(['/addnewuser'])
  }

  goToTotalCompaines() {
    this.router.navigate(['/accRec'])
  }

  goToExpense() {
    this.router.navigate(['/expense']);
  }

}
