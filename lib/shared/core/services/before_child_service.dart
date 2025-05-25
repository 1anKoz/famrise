import 'package:famrise/shared/core/entities/before_child.dart';
import 'package:famrise/shared/core/enums/before_child_step.dart';

class BeforeChildService {
  BeforeChild getBeforeChild(BeforeChildStep step) {
    var beforeChilds = _getMockBeforeChilds();
    return beforeChilds.firstWhere((beforeChild) => beforeChild.step == step);
  }

  List<BeforeChild> _getMockBeforeChilds() {
    return [
      BeforeChild(
        id: '1',
        title: 'Before Child 1',
        introduction:
            'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using Content here, content here, making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for lorem ipsum will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).',
        benefits: [
          'Benefit 1',
          'It is a long established fact that a reader will be distracted by ',
          'Benefit 3',
          'Benefit 4',
          'Benefit 5'
        ],
        homework:
            'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using Content here, content here, making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for lorem ipsum will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).',
        step: BeforeChildStep.introduction,
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
      ),
      BeforeChild(
        id: '2',
        title: 'Before Child 2',
        introduction: 'Introduction to Before Child 2',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 2',
        step: BeforeChildStep.livingConditions,
        readMoreUrl: 'https://www.googleapis.com',
      ),
      BeforeChild(
        id: '3',
        title: 'Before Child 3',
        introduction: 'Introduction to Before Child 3',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 3',
        step: BeforeChildStep.finance,
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/7786541381583912554',
      ),
      BeforeChild(
        id: '4',
        title: 'Before Child 4',
        introduction: 'Introduction to Before Child 4',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 4',
        step: BeforeChildStep.healthcare,
      ),
      BeforeChild(
        id: '5',
        title: 'Before Child 5',
        introduction: 'Introduction to Before Child 5',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 5',
        step: BeforeChildStep.diet,
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/589788992715408322',
      ),
      BeforeChild(
        id: '6',
        title: 'Before Child 6',
        introduction: 'Introduction to Before Child 6',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 6',
        step: BeforeChildStep.babyGear,
      ),
      BeforeChild(
        id: '7',
        title: 'Before Child 7',
        introduction: 'Introduction to Before Child 7',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 7',
        step: BeforeChildStep.babyProofingTheHouse,
      ),
      BeforeChild(
        id: '8',
        title: 'Before Child 8',
        introduction: 'Introduction to Before Child 8',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 8',
        step: BeforeChildStep.paperwork,
      ),
      BeforeChild(
        id: '9',
        title: 'Before Child 9',
        introduction: 'Introduction to Before Child 9',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 9',
        step: BeforeChildStep.workout,
      ),
      BeforeChild(
        id: '10',
        title: 'Before Child 10',
        introduction: 'Introduction to Before Child 10',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 10',
        step: BeforeChildStep.sexEducation,
      ),
      BeforeChild(
        id: '11',
        title: 'Before Child 11',
        introduction: 'Introduction to Before Child 11',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 11',
        step: BeforeChildStep.planningTheBirth,
      ),
      BeforeChild(
        id: '12',
        title: 'Before Child 12',
        introduction: 'Introduction to Before Child 12',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 12',
        step: BeforeChildStep.prepareYourFamily,
      ),
      BeforeChild(
        id: '13',
        title: 'Before Child 13',
        introduction: 'Introduction to Before Child 13',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 13',
        step: BeforeChildStep.finishYourBags,
      ),
      BeforeChild(
        id: '14',
        title: 'Before Child 14',
        introduction: 'Introduction to Before Child 14',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 14',
        step: BeforeChildStep.createMemories,
      ),
      BeforeChild(
        id: '15',
        title: 'Before Child 15',
        introduction: 'Introduction to Before Child 15',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 15',
        step: BeforeChildStep.attendParentingClasses,
      ),
      BeforeChild(
        id: '16',
        title: 'Before Child 16',
        introduction: 'Introduction to Before Child 16',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 16',
        step: BeforeChildStep.lifehacks,
      ),
      BeforeChild(
        id: '17',
        title: 'Before Child 17',
        introduction: 'Introduction to Before Child 17',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 17',
        step: BeforeChildStep.takeCareOfYourself,
      ),
      BeforeChild(
        id: '18',
        title: 'Before Child 18',
        introduction: 'Introduction to Before Child 18',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 18',
        step: BeforeChildStep.findParentingPals,
      ),
      BeforeChild(
        id: '19',
        title: 'Before Child 19',
        introduction: 'Introduction to Before Child 19',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 19',
        step: BeforeChildStep.theFirstWeek,
      ),
    ];
  }
}
