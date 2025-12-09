import 'package:eduelevate/models/models/question.dart';

import '../models/skill.dart';
import '../models/mock_booking.dart';

class DummyData {
  // Year -> list of skills
  static final Map<int, List<Skill>> yearSkills = {
    1: [
      Skill(
        id: '1-1',
        title: 'Communication Basics',
        description: 'Writing, speaking & presentation fundamentals',
      ),
      Skill(
        id: '1-2',
        title: 'Problem Solving',
        description: 'Logic puzzles and basic reasoning',
      ),
      Skill(
        id: '1-3',
        title: 'Intro to Programming',
        description: 'C / Python basics and hands-on labs',
      ),
    ],
    2: [
      Skill(
        id: '2-1',
        title: 'Data Structures & Algorithms',
        description: 'Arrays, LinkedList, Trees and basic algorithms',
      ),
      Skill(
        id: '2-2',
        title: 'Web Development Fundamentals',
        description: 'HTML/CSS/JS & simple web projects',
      ),
      Skill(
        id: '2-3',
        title: 'Aptitude Training',
        description: 'Quantitative and logical aptitude practice',
      ),
    ],
    3: [
      Skill(
        id: '3-1',
        title: 'Specialization Module',
        description: 'Choose: Data Science / Cloud / Mobile / Security',
      ),
      Skill(
        id: '3-2',
        title: 'Mock Interviews',
        description: 'Regular mock interviews & feedback cycles',
      ),
      Skill(
        id: '3-3',
        title: 'Industry Mini-Project',
        description: 'Live mini projects with company mentors',
      ),
    ],
    4: [
      Skill(
        id: '4-1',
        title: 'Placement Readiness',
        description: 'Resume, LinkedIn, HR round practice',
      ),
      Skill(
        id: '4-2',
        title: 'Advanced Technical Rounds',
        description: 'System design basics, coding rounds',
      ),
      Skill(
        id: '4-3',
        title: 'Internship/Final Project',
        description: 'Capstone with industry exposure',
      ),
    ],
  };

  // Aptitude sample questions
  static final List<Question> aptitudeQuestions = [
    Question(
      id: 'q1',
      question: 'If 5x + 3 = 23, what is x?',
      options: ['2', '4', '5', '6'],
      correctIndex: 1,
    ),
    Question(
      id: 'q2',
      question: 'Which data structure uses FIFO?',
      options: ['Stack', 'Queue', 'Tree', 'Graph'],
      correctIndex: 1,
    ),
    Question(
      id: 'q3',
      question: 'What is the time complexity of binary search?',
      options: ['O(n)', 'O(log n)', 'O(n log n)', 'O(1)'],
      correctIndex: 1,
    ),
  ];

  // In-memory bookings (mock interviews)
  static final List<MockBooking> bookings = [];

  // Helpers
  static List<Skill> getSkillsForYear(int year) {
    return yearSkills[year]?.map((s) => Skill(
          id: s.id,
          title: s.title,
          description: s.description,
          completed: s.completed,
        )).toList() ?? [];
  }

  static List<Skill> getAllSkills() {
    return yearSkills.values.expand((list) => list).toList();
  }
}