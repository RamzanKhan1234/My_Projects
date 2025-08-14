import { ComponentFixture, TestBed } from '@angular/core/testing';

import { IndividaulpurchaserecComponent } from './individaulpurchaserec.component';

describe('IndividaulpurchaserecComponent', () => {
  let component: IndividaulpurchaserecComponent;
  let fixture: ComponentFixture<IndividaulpurchaserecComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [IndividaulpurchaserecComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(IndividaulpurchaserecComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
