import { Component } from '@angular/core';
import { ApiService } from '../services/api.service';
import { NgFor, NgIf } from '@angular/common';
import { ActivatedRoute, RouterOutlet } from '@angular/router';

@Component({
  selector: 'app-individaulpurchaserec',
  imports: [NgFor, NgIf, RouterOutlet],
  templateUrl: './individaulpurchaserec.component.html',
  styleUrl: './individaulpurchaserec.component.css'
})
export class IndividaulpurchaserecComponent {
  userId: string = '';
  purchases: any[] = [];
  errorMessage = '';
  loading = false;

  totalPurchaseAmount = 0;
  totalDiscountAmount = 0;
  totalPayableAmount = 0;
  totalPaidAmount = 0;

  constructor(
    private purchaseService: ApiService,
    private route: ActivatedRoute
  ) { }

  ngOnInit(): void {
    this.route.queryParams.subscribe(params => {
      this.userId = params['user_id'];
      this.fetchPurchases();
    });
  }

  fetchPurchases(): void {
    this.loading = true;
    const numericUserId = +this.userId;
    this.purchaseService.getPurchasesByUserId(this.userId).subscribe({
      next: (res) => {
        this.purchases = res.data;
        this.calculateTotals(); // Recalculate totals after fetching data
        this.errorMessage = '';
        this.loading = false;
      },
      error: (err) => {
        this.errorMessage = err.error.message || 'Failed to load purchases';
        this.purchases = [];
        this.loading = false;
      }
    });
  }

  calculateTotals(): void {
    // Initialize totals
    this.totalPurchaseAmount = 0;
    this.totalDiscountAmount = 0;
    this.totalPayableAmount = 0;
    this.totalPaidAmount = 0;

    // Loop through each purchase item and calculate the totals
    this.purchases.forEach((item) => {
      // Calculate payable_amount (purchase_amount - pay_amount)
      const payableAmount = +item.purchase_amount - +item.pay_amount;

      // Add to the respective totals
      this.totalPurchaseAmount += +item.purchase_amount || 0;
      this.totalDiscountAmount += +item.discount_amount || 0;
      this.totalPayableAmount += payableAmount || 0;
      this.totalPaidAmount += +item.pay_amount || 0;

      // Update the item with the calculated payable_amount
      item.payable_amount = payableAmount;
    });
  }

}
