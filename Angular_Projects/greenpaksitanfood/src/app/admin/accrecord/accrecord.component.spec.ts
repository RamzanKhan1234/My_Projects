import { ComponentFixture, TestBed } from '@angular/core/testing';

import { AccrecordComponent } from './accrecord.component';

describe('AccrecordComponent', () => {
  let component: AccrecordComponent;
  let fixture: ComponentFixture<AccrecordComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [AccrecordComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(AccrecordComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
