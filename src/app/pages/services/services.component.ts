import { Component } from '@angular/core';

interface ServiceDetail {
  icon: string;
  title: string;
  description: string;
  features: string[];
  color: string;
}

@Component({
  selector: 'app-services',
  templateUrl: './services.component.html',
  styleUrls: ['./services.component.css']
})
export class ServicesComponent {
  services: ServiceDetail[] = [
    {
      icon: 'fas fa-boxes',
      title: 'LCL Consolidation',
      description: 'Less than Container Load consolidation services for cost-effective shipping of smaller cargo volumes.',
      features: [
        'Cost-effective for small shipments',
        'Flexible scheduling',
        'Global network coverage',
        'Real-time tracking',
        'Customs documentation support'
      ],
      color: '#3b82f6'
    },
    {
      icon: 'fas fa-ship',
      title: 'FCL Shipping',
      description: 'Full Container Load shipping solutions for large volume cargo with dedicated container service.',
      features: [
        'Dedicated container service',
        'Fast transit times',
        'Secure cargo handling',
        'Door-to-door delivery',
        'Comprehensive insurance'
      ],
      color: '#1e40af'
    },
    {
      icon: 'fas fa-plane',
      title: 'Air Freight',
      description: 'Express air freight services for time-sensitive shipments with global network coverage.',
      features: [
        'Express delivery options',
        'Global airport network',
        'Temperature-controlled options',
        'Dangerous goods handling',
        'Priority handling available'
      ],
      color: '#f97316'
    },
    {
      icon: 'fas fa-warehouse',
      title: 'Warehousing',
      description: 'Strategic warehousing and distribution solutions with advanced inventory management systems.',
      features: [
        'Strategic locations worldwide',
        'Advanced inventory management',
        'Pick and pack services',
        'Cross-docking capabilities',
        '24/7 security monitoring'
      ],
      color: '#059669'
    },
    {
      icon: 'fas fa-passport',
      title: 'Customs Clearance',
      description: 'Expert customs clearance services ensuring smooth international trade compliance.',
      features: [
        'Expert customs brokers',
        'Documentation preparation',
        'Duty optimization',
        'Compliance consulting',
        'Fast clearance processing'
      ],
      color: '#7c3aed'
    },
    {
      icon: 'fas fa-network-wired',
      title: 'Supply Chain Management',
      description: 'End-to-end supply chain optimization with real-time tracking and analytics.',
      features: [
        'End-to-end visibility',
        'Real-time analytics',
        'Performance optimization',
        'Risk management',
        'Cost reduction strategies'
      ],
      color: '#dc2626'
    }
  ];
}
