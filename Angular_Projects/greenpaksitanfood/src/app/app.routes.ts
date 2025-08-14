import { Routes } from '@angular/router';
import { LoginComponent } from './admin/auth/login/login.component';
import { AccrecordComponent } from './admin/accrecord/accrecord.component';
import { IndividualrecComponent } from './admin/individualrec/individualrec.component';
import { BillComponent } from './admin/bill/bill.component';
import { AdduserComponent } from './admin/adduser/adduser.component';
import { HomeComponent } from './admin/home/home.component';
import { ExpenseComponent } from './admin/expense/expense.component';
import { AddexpenseComponent } from './admin/expense/addexpense/addexpense.component';
import { PurchaseComponent } from './admin/purchase/purchase.component';
import { IndividaulpurchaserecComponent } from './admin/individaulpurchaserec/individaulpurchaserec.component';

export const routes: Routes = [
    { path: '', component: LoginComponent },
    { path: 'home', component: HomeComponent }, // Default: Login page
    { path: 'purchase', component: PurchaseComponent },
    { path: 'individualpurchaserec', component: IndividaulpurchaserecComponent },
    { path: 'addexpense', component: AddexpenseComponent },
    { path: 'expense', component: ExpenseComponent },
    { path: 'addnewuser', component: AdduserComponent },
    { path: 'login', component: LoginComponent },
    { path: 'accRec', component: AccrecordComponent },
    { path: 'inaccrec/:user_id/:partyname', component: IndividualrecComponent },
    { path: 'inacc/bill/:user_id/:partyname', component: BillComponent },
    // { path: 'inaccrec', component: IndividualrecComponent },
];