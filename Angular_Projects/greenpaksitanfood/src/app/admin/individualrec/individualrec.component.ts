import { Component, OnInit } from '@angular/core';
// import { ActivatedRoute, RouterLink, RouterOutlet, Router } from '@angular/router';
import { ApiService } from '../services/api.service';
import { HttpHeaders } from '@angular/common/http';
import { NgFor } from '@angular/common';
import { ActivatedRoute, RouterLink, RouterOutlet, Router } from '@angular/router';
import * as XLSX from 'xlsx';
import * as FileSaver from 'file-saver';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-individualrec',
  imports: [NgFor, RouterOutlet, RouterLink, FormsModule],
  templateUrl: './individualrec.component.html',
  styleUrl: './individualrec.component.css'
})
export class IndividualrecComponent implements OnInit {

  // accRecord: any[] = [];
  // grandTotal: number = 0;

  // constructor(private apiService: ApiService) { }

  // ngOnInit() {
  //   this.apiService.getIndividualAccountRec().subscribe((data: any) => {
  //     console.log('✅ Received:', data);
  //     this.accRecord = data.records;
  //     this.grandTotal = data.grand_total;
  //   });
  // }

  // trackById(index: number, item: any): number {
  //   return item.id;
  // }

  accRecord: any[] = [];
  grandTotal: number = 0;
  totalbillamount: number = 0;
  totalreceivedamount: number = 0;
  totaldebts: number = 0;

  partyName: string = '';
  userId: number = 0;
  searchTerm: string = '';

  constructor(
    private apiService: ApiService,
    private route: ActivatedRoute,
    private router: Router   // ✅ you have added router correctly now
  ) { }

  ngOnInit() {
    this.userId = Number(this.route.snapshot.paramMap.get('user_id')); // or 'id' if your route is like /inaccrec/:id
    this.partyName = this.route.snapshot.paramMap.get('partyname') || '';

    if (this.userId) {
      this.apiService.getIndividualAccountRec(this.userId).subscribe((data: any) => {
        console.log('✅ Received:', data);
        this.accRecord = data.records;
        this.grandTotal = data.grand_total;
        this.totalbillamount = data.total_bill_amount;
        this.totalreceivedamount = data.total_received;
        this.totaldebts = data.total_bebts
      });
    }
  }

  trackById(index: number, item: any): number {
    return item.id;
  }

  filteredRecords(): any[] {
    if (!this.searchTerm) return this.accRecord;

    const term = this.searchTerm.toLowerCase();

    return this.accRecord.filter(account =>
      account.item?.toLowerCase().includes(term) ||
      account.date?.toLowerCase().includes(term)
    );
  }

  gotoBillScreen() {
    if (this.userId && this.partyName) {
      this.router.navigate(['/inacc/bill', this.userId, this.partyName]);
    } else {
      console.error('Missing userId or partyName.');
    }
  }


  downloadExcel() {
    const worksheet: XLSX.WorkSheet = XLSX.utils.json_to_sheet(this.accRecord);
    const workbook: XLSX.WorkBook = { Sheets: { 'Account Record': worksheet }, SheetNames: ['Account Record'] };
    const excelBuffer: any = XLSX.write(workbook, { bookType: 'xlsx', type: 'array' });
    const data: Blob = new Blob([excelBuffer], { type: EXCEL_TYPE });
    FileSaver.saveAs(data, 'account-record.xlsx');
  }





  // gotobillscreen(){
  //   this.router.
  // }
  // gototherscr(number:userId) {
  //   this.router.navigate(['inacc/bill/',]);
  // }


}

const EXCEL_TYPE =
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=UTF-8';