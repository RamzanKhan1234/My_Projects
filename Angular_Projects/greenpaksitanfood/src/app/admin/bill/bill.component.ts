import { NgFor, NgIf } from '@angular/common';
import { HttpClient, } from '@angular/common/http';
import { Component } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { RouterLink, RouterOutlet, Route, ActivatedRoute } from '@angular/router';

@Component({
  selector: 'app-bill',
  imports: [
    FormsModule,
    RouterOutlet,
    NgFor,
    NgIf
  ],
  templateUrl: './bill.component.html',
  styleUrl: './bill.component.css'
})
export class BillComponent {



  // date: string = '';
  // items: any[] = [
  //   { item: '', quantity: 0, price: 0, received: 0, bebts: 0 }
  // ];

  // constructor(private http: HttpClient) { }

  // addItem() {
  //   this.items.push({ item: '', quantity: 0, price: 0, received: 0, bebts: 0 });
  // }

  // removeItem(index: number) {
  //   this.items.splice(index, 1);
  // }

  // submitBill() {
  //   const user_id = 173; // or dynamic user id
  //   const payload = {
  //     date: this.date,
  //     items: this.items
  //   };

  //   this.http.post(`http://127.0.0.1:3000/api/add/individual/accounts/record/${user_id}`, payload)
  //     .subscribe(
  //       (response) => {
  //         console.log('Bill submitted successfully', response);
  //         alert('Bill Submitted Successfully');
  //       },
  //       (error) => {
  //         console.error('Error submitting bill', error);
  //         alert('Error submitting bill');
  //       }
  //     );
  // }
  date: string = '';
  items: any[] = [{ item: '', quantity: 0, price: 0, received: 0, bebts: 0 }];
  loading = false;  // <-- add loading flag
  userId: number = 0;
  partyname: string = '';


  constructor(private http: HttpClient, private route: ActivatedRoute) { }


  ngOnInit() {
    this.userId = Number(this.route.snapshot.paramMap.get('user_id')); // or 'id' if your route is like /inaccrec/:id
    this.partyname = this.route.snapshot.paramMap.get('partyname') || '';
  }

  addItem() {
    this.items.push({ item: '', quantity: 0, price: 0, received: 0, bebts: 0 });
  }

  removeItem(index: number) {
    this.items.splice(index, 1);
  }


  billResponse: any = null; // <-- store server response

  submitBill() {
    this.loading = true;
    this.billResponse = null; // clear previous bill

    const data = {
      date: this.date,
      items: this.items
    };

    const headers = { 'Content-Type': 'application/json' };

    this.http.post(`http://127.0.0.1:3000/api/add/individual/accounts/record/${this.userId}`, data, { headers })
      .subscribe(
        (response: any) => {
          console.log(response);
          this.loading = false;
          this.billResponse = response; // <-- store the full response
          alert('Bill submitted successfully!');
        },
        (error) => {
          console.error(error);
          this.loading = false;
          alert('Something went wrong');
        }
      );
  }



  printBill() {
    const billContent = document.getElementById('bill-content');
    if (!billContent) return;

    const popupWindow = window.open('', '_blank', 'width=800,height=600');
    if (!popupWindow) return;

    popupWindow.document.open();
    popupWindow.document.write(`
    <html>
      <head>
        <title>Generated Bill</title>
        <style>
          body {
            font-family: Arial, sans-serif;
            padding: 20px;
          }
          h2, p {
            text-align: center;
          }
          table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
          }
          th, td {
            border: 1px solid black;
            padding: 10px;
            text-align: center;
          }
          .bill-logo {
            display: block;
            margin: 0 auto;
            width: 150px;
            height: auto;
          }
        </style>
      </head>
      <body onload="window.print(); window.close();">
        <img src="/bill/bill_logo.jpeg" alt="Bill Logo" class="bill-logo" />
        <h2>Bill Summary</h2>
        <p><strong>Party Name:</strong> ${this.partyname}</p>
        <p><strong>Bill No:</strong> ${this.billResponse.bill_no}</p>
        <p><strong>Total Balance:</strong> ${this.billResponse.total_balance}</p>
        <table>
          <thead>
            <tr>
              <th>Item</th>
              <th>Quantity</th>
              <th>Price</th>
              <th>Bill Amount</th>
              <th>Received</th>
              <th>Bebts</th>
              <th>Balance</th>
            </tr>
          </thead>
          <tbody>
            ${this.billResponse.items.map((item: any) => `
              <tr>
                <td>${item.item}</td>
                <td>${item.quantity}</td>
                <td>${item.price}</td>
                <td>${item.bill_amount}</td>
                <td>${item.received}</td>
                <td>${item.bebts}</td>
                <td>${item.balance}</td>
              </tr>
            `).join('')}
            <tr>
              <td colspan="6" style="text-align: right; font-weight: bold;">Grand Total:</td>
              <td style="text-align: center; font-weight: bold;">${this.billResponse.balance_sum}</td>
            </tr>
          </tbody>
        </table>
      </body>
    </html>
  `);
    popupWindow.document.close();
  }

}
