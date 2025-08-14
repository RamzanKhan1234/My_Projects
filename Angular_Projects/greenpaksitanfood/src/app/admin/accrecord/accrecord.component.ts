import { Component } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../services/api.service';
import { RouterLink, RouterOutlet, Router } from '@angular/router';
import { NgFor } from '@angular/common';

@Component({
  selector: 'app-accrecord',
  imports: [FormsModule, RouterOutlet, NgFor],
  templateUrl: './accrecord.component.html',
  styleUrl: './accrecord.component.css'
})
export class AccrecordComponent {
  accRecord: any;
  searchTerm: string = '';
  constructor(private apiService: ApiService, private router: Router) {

  }

  ngOnInit() {
    this.apiService.getAccountRec().subscribe((data: any) => {
      console.log(data);
      this.accRecord = data.data;
    });
  }

  filteredRecords(): any[] {
    if (!this.searchTerm) {
      return this.accRecord;
    }
    return this.accRecord.filter((account: any) =>
      account.company_name.toLowerCase().includes(this.searchTerm.toLowerCase())
    );
  }

  goToIndividualRecord(user_id: number, partyname: string) {
    this.router.navigate(['/inaccrec', user_id, partyname]); // id is used as user_id
  }

  trackById(index: number, item: any): number {
    return item.account_record.id;
  }


}
