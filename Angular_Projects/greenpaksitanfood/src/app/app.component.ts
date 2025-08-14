import { Component } from '@angular/core';
import { RouterLink, RouterOutlet } from '@angular/router';
// import { AccrecordComponent } from './admin/accrecord/accrecord.component';
// import { ApiService } from './admin/services/api.service';
import { AccrecordComponent } from "./admin/accrecord/accrecord.component";
import { LoginComponent } from "./admin/auth/login/login.component";
import { IndividualrecComponent } from "./admin/individualrec/individualrec.component";
import { BillComponent } from "./admin/bill/bill.component";
import { AdduserComponent } from "./admin/adduser/adduser.component";

@Component({
  selector: 'app-root',
  imports: [RouterOutlet, AccrecordComponent, LoginComponent, RouterLink, IndividualrecComponent, BillComponent, AdduserComponent],
  templateUrl: './app.component.html',
  styleUrl: './app.component.css'
})
export class AppComponent {
  title = 'greenpaksitanfood';
  // accRecord: any;
  // constructor(private apiService: ApiService) {
  // }
  // ngOnInit() {
  //   this.apiService.getAccountRec().subscribe((data: any) => {
  //     console.log(data);
  //     this.accRecord = data.data;
  //   });
  // }
}