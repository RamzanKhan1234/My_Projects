import { ComponentFixture, TestBed } from '@angular/core/testing';

import { IndividualrecComponent } from './individualrec.component';

describe('IndividualrecComponent', () => {
  let component: IndividualrecComponent;
  let fixture: ComponentFixture<IndividualrecComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [IndividualrecComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(IndividualrecComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
