import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class ApiService {

  private apiUrl = 'http://127.0.0.1:3000/api';



  constructor(private http: HttpClient) { }
  getAccountRec() {
    const url = 'http://127.0.0.1:3000/api/view/accounts/record';
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.get(url, { headers });
  }

  // getIndividualAccountRec(useriId: any) {
  //   var url = 'http://127.0.0.1:10000/api/view/individual/accounts/record/${useriId}';
  //   const headers = new HttpHeaders({
  //     'Content-Type': 'application/json'
  //   });
  //   return this.http.get(url, { headers });
  // }

  getIndividualAccountRec(useriId: any) {
    const url = `http://127.0.0.1:3000/api/view/individual/accounts/record/${useriId}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.get(url, { headers });
  }

  login(data: any) {
    const url = 'http://127.0.0.1:3000/api/admin/login';

    const headers = new HttpHeaders({
      'Content-Type': 'application/json',
    });

    return this.http.post(url, data, { headers });
  }

  //admin register user

  registerUser(data: any): Observable<any> {
    return this.http.post(`${this.apiUrl}/register/user`, data);
  }


  getExpenses(): Observable<any> {
    return this.http.get<any>(`${this.apiUrl}/admin/view/expanse`);
  }

  //view all purchase AC record

  getAllPurchaseSummaries(): Observable<any> {
    return this.http.get(`${this.apiUrl}/admin/view/purchases`);
  }

  //view individual pruchase rec
  getPurchasesByUserId(userId: string): Observable<any> {
    return this.http.get(`${this.apiUrl}/admin/view/individual/purchases/${userId}`);
  }

}
