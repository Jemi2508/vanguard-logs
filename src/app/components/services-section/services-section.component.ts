import { Component } from '@angular/core';

interface Service {
  icon: string;
  title: string;
  description: string;
  color: string;
}

@Component({
  selector: 'app-services-section',
  templateUrl: './services-section.component.html',
  styleUrls: ['./services-section.component.css']
})
export class ServicesSectionComponent {
  services: Service[] = [
    {
      icon: 'fas fa-boxes',
      title: 'LCL Consolidation',
      description: 'Less than Container Load consolidation services for cost-effective shipping of smaller cargo volumes.',
      color: '#3b82f6'
    },
    {
      icon: 'fas fa-ship',
      title: 'FCL Shipping',
      description: 'Full Container Load shipping solutions for large volume cargo with dedicated container service.',
      color: '#1e40af'
    },
    {
      icon: 'fas fa-plane',
      title: 'Air Freight',
      description: 'Express air freight services for time-sensitive shipments with global network coverage.',
      color: '#f97316'
    },
    {
      icon: 'fas fa-warehouse',
      title: 'Warehousing',
      description: 'Strategic warehousing and distribution solutions with advanced inventory management systems.',
      color: '#059669'
    },
    {
      icon: 'fas fa-passport',
      title: 'Customs Clearance',
      description: 'Expert customs clearance services ensuring smooth international trade compliance.',
      color: '#7c3aed'
    },
    {
      icon: 'fas fa-network-wired',
      title: 'Supply Chain Management',
      description: 'End-to-end supply chain optimization with real-time tracking and analytics.',
      color: '#dc2626'
    }
  ];
}
