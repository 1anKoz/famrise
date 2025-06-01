import 'package:famrise/shared/core/entities/hard_talk_tile.dart';

class HardTalkTileService {
  List<HardTalkTile> getHardTalks() {
    return _mockHardTalks();
  }

  HardTalkTile getHardTalkById(String id) {
    return _mockHardTalks().firstWhere(
      (hardTalk) => hardTalk.id == id,
      orElse: () => throw Exception('Hard talk with ID $id not found'),
    );
  }

  List<HardTalkTile> _mockHardTalks() {
    return [
      HardTalkTile(
        id: '1',
        title: 'Sex and Reproduction',
        description:
            'How to talk to your children about sex and reproduction in an age-appropriate way.',
        imageUrl:
            'https://img.freepik.com/free-vector/family-couple-talking-kid-home_74855-5270.jpg?w=740&t=st=1706287361~exp=1706287961~hmac=4d3ef83a1c5dbd23e6b8c3fb06e48d6e36b2f8a0a6b54b017d9bf0a76ecf6142',
      ),
      HardTalkTile(
        id: '2',
        title: 'Death and Loss',
        description:
            'Guiding children through the difficult concepts of death, grief, and loss.',
        imageUrl:
            'https://img.freepik.com/free-vector/family-visiting-grave-memorial-day-concept_23-2148628128.jpg?w=740&t=st=1706287401~exp=1706288001~hmac=2dc89a2a8cc9dd3bb58c32c3c4b47fb36e85fa9b1a4cba87ea3cf6f8a02f9624',
      ),
      HardTalkTile(
        id: '3',
        title: 'Divorce and Separation',
        description:
            'How to explain divorce or separation to children and support them through changes.',
        imageUrl:
            'https://img.freepik.com/free-vector/family-conflicts-concept-illustration_114360-2232.jpg?w=740&t=st=1706287436~exp=1706288036~hmac=be8c5f3b68195bacd0da7fe9e7a3a2c41c01a2a4e58a27c3d40dda35e4be8fa2',
      ),
      HardTalkTile(
        id: '4',
        title: 'Bullying',
        description:
            'Discussing bullying with your child, whether theyre the victim, bystander, or perpetrator.',
        imageUrl:
            'https://img.freepik.com/free-vector/stop-bullying-concept-illustration_114360-8009.jpg?w=740&t=st=1706287469~exp=1706288069~hmac=d1e9f7e51a84c9d6f1fa2a5d24cc59f8b82c95115d1bb47ff04d9b49d0d5febb',
      ),
      HardTalkTile(
        id: '5',
        title: 'Internet Safety',
        description:
            'Teaching children about online dangers and responsible internet use.',
        imageUrl:
            'https://img.freepik.com/free-vector/cyber-security-concept_23-2148530843.jpg?w=740&t=st=1706287499~exp=1706288099~hmac=17aa75608e6ef4e798f7f0c69bcd9c1fe1b14adcc3d9bb5f27c3a6e43c63c800',
      ),
      HardTalkTile(
        id: '6',
        title: 'Substance Abuse',
        description:
            'Approaching conversations about drugs, alcohol, and addiction with teens.',
        imageUrl:
            'https://img.freepik.com/free-vector/drug-addiction-abstract-concept-illustration_335657-3887.jpg?w=740&t=st=1706287534~exp=1706288134~hmac=1a02fe8e9fde4bc5e27e68b4bb74f32ec75a72b9f1d6957a1b3cf4f3d9b32fdb',
      ),
      HardTalkTile(
        id: '7',
        title: 'Mental Health',
        description:
            'How to discuss mental health issues and emotional wellbeing with children.',
        imageUrl:
            'https://img.freepik.com/free-vector/children-mental-disorder-concept-illustration_114360-8050.jpg?w=740&t=st=1706287568~exp=1706288168~hmac=8dc07b42fc7a6e3efd007f0a5bac26fdd3d4f71fa2ade7e8ff5d6bd88de7d03c',
      ),
      HardTalkTile(
        id: '8',
        title: 'Body Image',
        description:
            'Fostering a healthy body image and discussing societal pressures with children.',
        imageUrl:
            'https://img.freepik.com/free-vector/mother-daughter-relationships-concept-illustration_114360-8793.jpg?w=740&t=st=1706287596~exp=1706288196~hmac=1c74c0a41e4d8c15c77e5d8eee8da0d3b92d60d85ec3be2a3d5fbac5e9be7842',
      ),
    ];
  }
}
