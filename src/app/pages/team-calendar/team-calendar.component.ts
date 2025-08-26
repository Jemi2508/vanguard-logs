import { Component } from '@angular/core';

interface CalendarEvent {
  id: number;
  title: string;
  date: string;
  time: string;
  type: string;
  description: string;
}

@Component({
  selector: 'app-team-calendar',
  templateUrl: './team-calendar.component.html',
  styleUrls: ['./team-calendar.component.css']
})
export class TeamCalendarComponent {
  currentDate = new Date();
  events: CalendarEvent[] = [
    {
      id: 1,
      title: 'Team Meeting',
      date: '2024-01-15',
      time: '10:00 AM',
      type: 'meeting',
      description: 'Weekly team sync and project updates'
    },
    {
      id: 2,
      title: 'Client Presentation',
      date: '2024-01-18',
      time: '2:00 PM',
      type: 'presentation',
      description: 'Present logistics solutions to major client'
    },
    {
      id: 3,
      title: 'Training Session',
      date: '2024-01-20',
      time: '9:00 AM',
      type: 'training',
      description: 'New software training for operations team'
    },
    {
      id: 4,
      title: 'Shipment Review',
      date: '2024-01-22',
      time: '11:00 AM',
      type: 'review',
      description: 'Monthly shipment performance review'
    }
  ];

  getCurrentMonth(): string {
    return this.currentDate.toLocaleDateString('en-US', { month: 'long', year: 'numeric' });
  }

  getEventTypeClass(type: string): string {
    switch (type) {
      case 'meeting': return 'event-meeting';
      case 'presentation': return 'event-presentation';
      case 'training': return 'event-training';
      case 'review': return 'event-review';
      default: return 'event-default';
    }
  }

  getEventIcon(type: string): string {
    switch (type) {
      case 'meeting': return 'fas fa-users';
      case 'presentation': return 'fas fa-presentation';
      case 'training': return 'fas fa-graduation-cap';
      case 'review': return 'fas fa-chart-line';
      default: return 'fas fa-calendar';
    }
  }
}
