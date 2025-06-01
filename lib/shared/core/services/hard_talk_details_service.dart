import 'package:famrise/shared/core/entities/hard_talk_details.dart';

class HardTalkDetailsService {
  HardTalkDetails getHardTalkDetailsByTalkId(String hardTalkId) {
    final hardTalkDetails = _getMockHardTalkDetails();
    return hardTalkDetails.firstWhere(
      (details) => details.hardTalkId == hardTalkId,
      orElse: () => throw Exception(
          'Hard talk details for talk ID $hardTalkId not found'),
    );
  }

  List<HardTalkDetails> _getMockHardTalkDetails() {
    return [
      HardTalkDetails(
        id: '1',
        before:
            'Prepare yourself with accurate information. Consider what is age-appropriate for your child. Choose a private, comfortable setting where your child feels safe to ask questions.',
        during:
            'Use simple, accurate language. Answer questions honestly but only provide as much detail as necessary. Affirm that this is a normal part of human development and they can always come to you with questions.',
        after:
            'Check in periodically to see if they have more questions. Provide age-appropriate books or resources if they want to learn more. Remind them they can always talk to you about this topic.',
        adviceForParents: [
          'Don\'t wait for "the talk" – have ongoing conversations as they grow',
          'Use proper terminology for body parts',
          'Stay calm and matter-of-fact, even if you feel uncomfortable',
          'Emphasize consent, respect, and healthy relationships',
          'Avoid shame-based messaging'
        ],
        adviceForChildren: [
          'It\'s okay to ask questions about your body',
          'Your body belongs to you',
          'You can always talk to trusted adults if you have questions',
          'Everyone\'s body develops at different rates',
          'Respect other people\'s privacy and bodies'
        ],
        potentialQuestions: [
          'Where do babies come from?',
          'Why do boys and girls have different parts?',
          'What is sex?',
          'When will my body change?',
          'Is what I\'m feeling normal?'
        ],
        importantTopics: [
          'Body autonomy and consent',
          'Puberty and physical development',
          'Reproduction basics',
          'Healthy relationships',
          'Personal boundaries'
        ],
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
        hardTalkId: '1',
      ),
      HardTalkDetails(
        id: '2',
        before:
            'Consider your child\'s age and understanding of life concepts. Think about your own beliefs about death and what you want to convey. Choose a quiet time without distractions.',
        during:
            'Use clear, concrete language - avoid euphemisms like "passed away" or "gone to sleep." Be honest about what happened. Reassure them that their feelings are normal and that you\'re there for them.',
        after:
            'Continue to check in on their feelings. Watch for signs of prolonged grief that might need professional support. Involve them in age-appropriate memorials if relevant.',
        adviceForParents: [
          'Be prepared for different reactions – anger, confusion, or seeming indifference are all normal',
          'Don\'t hide your own grief, but manage it appropriately',
          'Maintain routines to provide security and normalcy',
          'Answer questions honestly, even if the answer is "I don\'t know"',
          'Consider cultural and religious contexts that may help provide comfort'
        ],
        adviceForChildren: [
          'It\'s okay to feel sad, angry, or confused',
          'You can talk about your feelings whenever you need to',
          'Asking questions is good and helps understand what happened',
          'Remember happy memories about the person who died',
          'It\'s not your fault when someone dies'
        ],
        potentialQuestions: [
          'What happens when someone dies?',
          'Will you die too?',
          'Can they come back?',
          'Does it hurt to die?',
          'Why did they have to die?'
        ],
        importantTopics: [
          'The permanence of death',
          'The grieving process',
          'Memorializing loved ones',
          'Different cultural views of death',
          'Finding comfort during loss'
        ],
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
        hardTalkId: '2',
      ),
      HardTalkDetails(
        id: '3',
        before:
            'Plan what you will say together with your co-parent if possible. Prepare for emotional reactions. Choose a time when there\'s no rush and your child is calm.',
        during:
            'Emphasize that both parents still love them and that the divorce is not their fault. Be clear that this is an adult decision. Avoid blaming the other parent. Focus on what will stay the same and what will change.',
        after:
            'Maintain consistent routines across both households if possible. Watch for signs of distress. Continue to reassure them of both parents\' love. Consider professional support if needed.',
        adviceForParents: [
          'Never use children as messengers between parents',
          'Avoid speaking negatively about your ex-partner in front of children',
          'Be consistent with rules and expectations across households when possible',
          'Acknowledge their feelings without making them feel responsible for your emotions',
          'Shield children from adult conflicts and legal discussions'
        ],
        adviceForChildren: [
          'This is not your fault',
          'Both parents still love you',
          'It\'s okay to love both parents',
          'Your feelings matter and are normal',
          'Some things will change, but many important things will stay the same'
        ],
        potentialQuestions: [
          'Why don\'t you love each other anymore?',
          'Where will I live?',
          'Will I still see both of you?',
          'Is it because of something I did?',
          'Will you ever get back together?'
        ],
        importantTopics: [
          'Continued parental love despite separation',
          'Living arrangements and routines',
          'Communication between homes',
          'Expressing feelings appropriately',
          'Building new family structures'
        ],
        readMoreUrl: null,
        hardTalkId: '3',
      ),
      HardTalkDetails(
        id: '4',
        before:
            'Gather information about the situation. Create a safe, non-judgmental space. Consider whether you need to involve the school or other parents.',
        during:
            'Listen actively without interrupting. Ask open-ended questions. Validate their feelings. Discuss strategies for handling different situations. Emphasize the importance of empathy and standing up for others.',
        after:
            'Follow up regularly to see how things are going. Maintain communication with teachers if school is involved. Watch for signs of continued distress. Praise positive behavior and choices.',
        adviceForParents: [
          'Take all reports of bullying seriously',
          'Teach the difference between reporting and tattling',
          'Model respectful conflict resolution at home',
          'Help build self-confidence and assertiveness',
          'Involve appropriate authorities if bullying involves threats or physical harm'
        ],
        adviceForChildren: [
          'Bullying is never okay, and it\'s not your fault if you\'re being bullied',
          'Tell a trusted adult if you or someone else is being bullied',
          'Stand up for others when it\'s safe to do so',
          'Words can hurt just as much as physical actions',
          'Being different is not a reason to treat someone badly'
        ],
        potentialQuestions: [
          'Why are they picking on me?',
          'What should I do if I see someone being bullied?',
          'Should I fight back?',
          'What if telling an adult makes it worse?',
          'Why do some kids bully others?'
        ],
        importantTopics: [
          'Different types of bullying (physical, verbal, social, cyber)',
          'Bystander responsibility',
          'Building empathy',
          'Assertiveness vs. aggression',
          'Digital citizenship and online behavior'
        ],
        readMoreUrl: null,
        hardTalkId: '4',
      ),
      HardTalkDetails(
        id: '5',
        before:
            'Educate yourself about online risks. Set clear boundaries and rules. Consider what access is age-appropriate.',
        during:
            'Discuss both the benefits and risks of the internet. Talk about digital footprints and privacy. Establish family rules for screen time and online behavior. Emphasize the importance of telling you if something uncomfortable happens online.',
        after:
            'Check in regularly about online experiences. Use parental controls appropriate for their age. Monitor activity while respecting growing independence. Model healthy digital habits yourself.',
        adviceForParents: [
          'Keep devices in common areas of the home',
          'Use parental controls but explain why they\'re necessary',
          'Stay informed about new apps and platforms',
          'Create a family media agreement',
          'Be approachable so kids will come to you if they encounter problems'
        ],
        adviceForChildren: [
          'Never share personal information online',
          'Not everyone online is who they say they are',
          'Think before you post – the internet remembers forever',
          'Tell a trusted adult if something makes you uncomfortable',
          'Treat others online with the same respect as in person'
        ],
        potentialQuestions: [
          'Why can\'t I use this app when my friends can?',
          'What should I do if someone I don\'t know messages me?',
          'Why is screen time limited?',
          'What information is okay to share online?',
          'What if I see something scary or inappropriate?'
        ],
        importantTopics: [
          'Digital footprints and online reputation',
          'Cyberbullying',
          'Privacy settings and passwords',
          'Critical thinking about online information',
          'Balanced technology use'
        ],
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
        hardTalkId: '5',
      ),
      HardTalkDetails(
        id: '6',
        before:
            'Research accurate information about substances and addiction. Consider your family history. Reflect on your own behaviors and modeling.',
        during:
            'Focus on health and safety rather than scare tactics. Discuss peer pressure and decision-making strategies. Talk about legal consequences. Share age-appropriate facts about how substances affect the developing brain.',
        after:
            'Keep the conversation ongoing. Watch for warning signs of substance use. Maintain open communication without judgment. Know when to seek professional help if needed.',
        adviceForParents: [
          'Start conversations early, before the teen years',
          'Share family history of addiction if relevant',
          'Discuss media portrayals of substance use',
          'Focus on health impacts rather than moralizing',
          'Know your teen\'s friends and their activities'
        ],
        adviceForChildren: [
          'You can always call home for help, no questions asked',
          'True friends won\'t pressure you to do things that make you uncomfortable',
          'It\'s okay to say no and walk away',
          'Some substances are especially dangerous for growing brains',
          'Addiction can happen even to "good kids" who think they\'re just experimenting'
        ],
        potentialQuestions: [
          'Did you drink/smoke/use drugs when you were my age?',
          'Why are some drugs legal and others illegal?',
          'What\'s the big deal about trying something once?',
          'What if my friends think I\'m uncool if I don\'t join in?',
          'How do I know if someone has a problem with substances?'
        ],
        importantTopics: [
          'Brain development and substance effects',
          'Addiction science and risk factors',
          'Healthy coping mechanisms for stress',
          'Refusal skills and exit strategies',
          'Recognizing when to get help'
        ],
        readMoreUrl: null,
        hardTalkId: '6',
      ),
      HardTalkDetails(
        id: '7',
        before:
            'Educate yourself about common mental health issues. Consider your family\'s mental health history. Reflect on the language you use around mental health.',
        during:
            'Normalize talking about feelings. Explain that mental health is as important as physical health. Discuss healthy coping strategies for stress and difficult emotions. Emphasize that getting help for mental health is a sign of strength, not weakness.',
        after:
            'Continue open conversations about emotions. Model healthy emotional regulation. Watch for warning signs of mental health issues. Know resources and professional support options.',
        adviceForParents: [
          'Use accurate, non-stigmatizing language around mental health',
          'Validate emotions without minimizing them',
          'Teach and model healthy coping strategies',
          'Know the warning signs of common mental health conditions',
          'Familiarize yourself with available support resources'
        ],
        adviceForChildren: [
          'All feelings are valid, even difficult ones',
          'It\'s okay to ask for help when you\'re struggling',
          'Mental health challenges are not your fault',
          'Different things help different people feel better',
          'Many people experience mental health challenges'
        ],
        potentialQuestions: [
          'What does it mean to be depressed versus just sad?',
          'Why do some people hurt themselves?',
          'Can kids have mental health problems?',
          'How do you know if someone needs help?',
          'Why do I worry so much about things?'
        ],
        importantTopics: [
          'Emotional literacy and identifying feelings',
          'Stress management techniques',
          'The mind-body connection',
          'When and how to seek professional help',
          'Supporting friends with mental health challenges'
        ],
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
        hardTalkId: '7',
      ),
      HardTalkDetails(
        id: '8',
        before:
            'Reflect on your own relationship with your body and the messages you convey. Consider media influences on body image. Prepare positive, body-neutral language.',
        during:
            'Focus on body functionality over appearance. Discuss media literacy and unrealistic beauty standards. Emphasize health, strength, and what bodies can do rather than how they look. Model positive self-talk about your own body.',
        after:
            'Continue to monitor media consumption and its messages. Watch for signs of body dissatisfaction or disordered eating. Consistently reinforce body-positive messages. Celebrate diverse body types in books, media, and conversation.',
        adviceForParents: [
          'Avoid commenting on your own or others\' weight or appearance',
          'Don\'t categorize foods as "good" or "bad"',
          'Encourage physical activity for fun and strength, not weight control',
          'Help children critically analyze media messages',
          'Celebrate body diversity in your family and community'
        ],
        adviceForChildren: [
          'Bodies come in all shapes and sizes, and that\'s normal',
          'Your worth is not determined by how you look',
          'Images in media are often altered and unrealistic',
          'Changes during puberty are normal and happen at different rates',
          'Focus on what your body can do, not just how it looks'
        ],
        potentialQuestions: [
          'Why don\'t I look like the people in magazines/online?',
          'Am I fat/skinny/ugly?',
          'Why does my body look different from my friends\'?',
          'Why do people make comments about how I look?',
          'Should I diet to change my body?'
        ],
        importantTopics: [
          'Media literacy and recognizing altered images',
          'Body diversity and acceptance',
          'Puberty and normal body changes',
          'Healthy relationships with food and exercise',
          'Self-worth beyond appearance'
        ],
        readMoreUrl: null,
        hardTalkId: '8',
      ),
    ];
  }
}
