# UML-діаграма системи університету

Діаграма показує основні класи навчальної моделі, спадкування від `Person`
та зв'язки університету зі студентами, викладачами й курсами.

```mermaid
classDiagram
    class Person {
        <<abstract>>
        +String id
        +String firstName
        +String lastName
        +DateTime birthDate
        +String fullName
        +int age
        +String role
    }

    class Student {
        +List~String~ enrolledCourses
        +Map~String, double~ grades
        +double gpa
        +enrollInCourse(String courseId)
        +addGrade(String courseId, double grade)
        +getPassedCourses() List~String~
        +toJson() Map
        +fromJson(Map json) Student
    }

    class Professor {
        +String department
        +List~String~ taughtCourses
        +double salary
        +assignCourse(String courseId)
    }

    class Course {
        +String id
        +String name
        +String description
        +int credits
        +String instructor
        +List~String~ prerequisites
        +hasPrerequisites() bool
        +canStudentEnroll(Student student) bool
    }

    class University {
        +String name
        +List~Student~ students
        +List~Professor~ professors
        +List~Course~ courses
        +addStudent(Student student)
        +updateStudent(Student updatedStudent)
        +removeStudent(String studentId)
        +findStudentById(String id) Student
        +getStudentsByCourse(String courseId) List~Student~
        +getAvailableCoursesForStudent(String studentId) List~Course~
        +generateStatistics() Map
    }

    Person <|-- Student
    Person <|-- Professor
    University "1" o-- "0..*" Student : manages
    University "1" o-- "0..*" Professor : employs
    University "1" o-- "0..*" Course : offers
    Student "0..*" --> "0..*" Course : enrolls by ID
    Professor "0..*" --> "0..*" Course : teaches by ID
    Course "0..*" --> "0..*" Course : prerequisites by ID
```

Студент, викладач і курс зберігають зв'язки через ідентифікатори курсів.
