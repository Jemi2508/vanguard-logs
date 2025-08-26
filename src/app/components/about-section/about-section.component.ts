import { Component } from '@angular/core';

@Component({
  selector: 'app-about-section',
  templateUrl: './about-section.component.html',
  styleUrls: ['./about-section.component.css']
})
export class AboutSectionComponent {
  stats = [
    { number: '25+', label: 'Years Experience' },
    { number: '150+', label: 'Countries Served' },
    { number: '10K+', label: 'Happy Clients' },
    { number: '99.9%', label: 'On-Time Delivery' }
  ];
}
