import { Component } from '@angular/core';
import { ApiService } from '../services/api.service';
import { NgFor, NgIf } from '@angular/common';
import { Route, Router, RouterOutlet } from '@angular/router';


@Component({
  selector: 'app-purchase',
  imports: [NgIf, RouterOutlet, NgFor],
  templateUrl: './purchase.component.html',
  styleUrl: './purchase.component.css'
})
export class PurchaseComponent {
  purchaseSummaries: any[] = [];
  isLoading: boolean = true;
  errorMessage: string = '';

  // Variables to hold total sums
  totalPurchaseAmount: number = 0;
  totalDiscountAmount: number = 0;
  totalPayableAmount: number = 0;
  totalPaidAmount: number = 0;
  totalFinalBalance: number = 0;

  constructor(private purchaseService: ApiService, private router: Router) { }

  ngOnInit(): void {
    this.fetchPurchaseSummaries();
  }

  fetchPurchaseSummaries(): void {
    this.purchaseService.getAllPurchaseSummaries().subscribe({
      next: (res) => {
        if (res.status) {
          this.purchaseSummaries = res.data;
          this.calculateTotals();
        } else {
          this.errorMessage = res.message;
        }
        this.isLoading = false;
      },
      error: (err) => {
        this.errorMessage = 'API Error: ' + err.message;
        this.isLoading = false;
      }
    });
  }

  // Method to calculate the total sums
  calculateTotals(): void {
    this.totalPurchaseAmount = 0;
    this.totalDiscountAmount = 0;
    this.totalPayableAmount = 0;
    this.totalPaidAmount = 0;
    this.totalFinalBalance = 0;

    this.purchaseSummaries.forEach((summary) => {
      this.totalPurchaseAmount += +summary.total_purchase_amount || 0;
      this.totalDiscountAmount += +summary.total_discount_amount || 0;
      this.totalPayableAmount += +summary.total_payable_amount || 0;
      this.totalPaidAmount += +summary.total_paid_amount || 0;
      this.totalFinalBalance += +summary.final_balance || 0;
    });
  }

  goToDetails(userId: number, partiesName: string, column: string): void {
    this.router.navigate(['individualpurchaserec/', userId, partiesName]);
  }

}
