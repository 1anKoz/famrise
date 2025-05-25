import 'package:famrise/shared/core/entities/before_child.dart';

//TODO: Consider using an enum for all before-child steps. That way images and titles etc. can be hardcoded and I will only fetch the contents from the db
class BeforeChildService {
  List<BeforeChild> getBeforeChilds() {
    return _getMockBeforeChilds();
  }

  List<BeforeChild> _getMockBeforeChilds() {
    return [
      BeforeChild(
        id: '1',
        title: 'Before Child 1',
        introduction: 'Introduction to Before Child 1',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 1',
        order: 0,
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
      ),
      BeforeChild(
        id: '2',
        title: 'Before Child 2',
        introduction: 'Introduction to Before Child 2',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 2',
        order: 1000,
      ),
      BeforeChild(
        id: '3',
        title: 'Before Child 3',
        introduction: 'Introduction to Before Child 3',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 3',
        order: 2000,
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/7786541381583912554',
      ),
      BeforeChild(
        id: '4',
        title: 'Before Child 4',
        introduction: 'Introduction to Before Child 4',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 4',
        order: 3000,
      ),
      BeforeChild(
        id: '5',
        title: 'Before Child 5',
        introduction: 'Introduction to Before Child 5',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 5',
        order: 4000,
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/589788992715408322',
      ),
      BeforeChild(
        id: '6',
        title: 'Before Child 6',
        introduction: 'Introduction to Before Child 6',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 6',
        order: 5000,
      ),
      BeforeChild(
        id: '7',
        title: 'Before Child 7',
        introduction: 'Introduction to Before Child 7',
        benefits: ['Benefit 1', 'Benefit 2'],
        homework: 'Homework for Before Child 7',
        order: 6000,
      ),
      BeforeChild(
        id: '8',
        title: 'Before Child 8',
        introduction: 'Introduction to Before Child 8',
        benefits: ['Benefit 3', 'Benefit 4'],
        homework: 'Homework for Before Child 8',
        order: 7000,
      ),
    ];
  }
}
