import { Component } from '@angular/core';

interface JobPosition {
  title: string;
  department: string;
  location: string;
  type: string;
  description: string;
  requirements: string[];
}

@Component({
  selector: 'app-careers',
  templateUrl: './careers.component.html',
  styleUrls: ['./careers.component.css']
})
export class CareersComponent {
  jobPositions: JobPosition[] = [
    {
      title: 'Senior Logistics Coordinator',
      department: 'Operations',
      location: 'Global City, GC',
      type: 'Full-time',
      description: 'Lead logistics operations and coordinate with international partners to ensure smooth cargo movement.',
      requirements: [
        '5+ years in logistics coordination',
        'Experience with international shipping',
        'Strong communication skills',
        'Bachelor\'s degree in Supply Chain or related field'
      ]
    },
    {
      title: 'Supply Chain Analyst',
      department: 'Analytics',
      location: 'Remote',
      type: 'Full-time',
      description: 'Analyze supply chain data to optimize routes, reduce costs, and improve efficiency.',
      requirements: [
        '3+ years in supply chain analysis',
        'Proficiency in data analysis tools',
        'Experience with logistics software',
        'Master\'s degree preferred'
      ]
    },
    {
      title: 'Customer Success Manager',
      department: 'Customer Service',
      location: 'Global City, GC',
      type: 'Full-time',
      description: 'Build and maintain relationships with key clients, ensuring their satisfaction and success.',
      requirements: [
        '4+ years in customer success',
        'Experience in logistics industry',
        'Excellent problem-solving skills',
        'Bachelor\'s degree required'
      ]
    },
    {
      title: 'Software Developer',
      department: 'Technology',
      location: 'Remote',
      type: 'Full-time',
      description: 'Develop and maintain logistics software solutions to improve operational efficiency.',
      requirements: [
        '3+ years in software development',
        'Experience with Angular, Node.js',
        'Knowledge of logistics systems',
        'Bachelor\'s degree in Computer Science'
      ]
    }
  ];
}
