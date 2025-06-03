import 'package:famrise/shared/core/entities/self_care_details.dart';

class SelfCareDetailsService {
  SelfCareDetails getSelfCareDetailsByTileId(String tileId) {
    final details = _mockSelfCareDetails();
    return details.firstWhere(
      (detail) => detail.selfCareTileId == tileId,
      orElse: () =>
          throw Exception('Self-care details for tile ID $tileId not found'),
    );
  }

  List<SelfCareDetails> _mockSelfCareDetails() {
    return [
      SelfCareDetails(
        id: '1',
        note:
            'Healthy boundaries are essential for maintaining your well-being and nurturing positive relationships. They help define where you end and others begin, protecting your physical and emotional space. For parents, setting boundaries is not selfish—it\'s necessary for sustainable caregiving.',
        benefits: [
          'Reduces stress and prevents burnout',
          'Improves relationship quality and communication',
          'Models healthy relationship skills for children',
          'Increases self-esteem and personal confidence',
          'Creates space for personal growth and self-care'
        ],
        boundaryGuidance:
            'Start by identifying your limits—what behaviors, requests, or situations make you feel uncomfortable, resentful, or drained. Begin setting small boundaries first, using clear, direct language without lengthy justifications. Remember that "No" is a complete sentence. Consistency is key; maintain your boundaries even when others push back. Use "I" statements to express your needs, such as "I need time to myself when I first get home from work."',
        partnerConsiderations:
            'Your partner may initially resist new boundaries, especially if they\'ve grown accustomed to certain patterns. Approach boundary conversations during calm moments, not in the heat of conflict. Emphasize that boundaries will ultimately strengthen your relationship and enable you to be more present and engaged. Invite your partner to share their boundaries too, making it a mutual exchange rather than a one-sided limitation.',
        avoidBehaviors: [
          'Apologizing when setting a reasonable boundary',
          'Setting boundaries in an accusatory or blaming way',
          'Being inconsistent with your boundaries',
          'Setting boundaries only when you\'re already overwhelmed',
          'Expecting others to automatically know your boundaries without communication'
        ],
        selfValidation:
            'Your needs matter just as much as anyone else\'s. Setting boundaries isn\'t selfish—it\'s an act of self-respect that allows you to be your best self for those you love. You are not responsible for others\' emotional reactions to your healthy boundaries. Remember that discomfort during boundary-setting is normal and temporary; the long-term benefits far outweigh the short-term unease.',
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
        selfCareTileId: '1',
      ),
      SelfCareDetails(
        id: '2',
        note:
            'Taking time for yourself isn\'t a luxury—it\'s essential for your well-being and affects how you show up for your family. Quality parenting comes from a replenished emotional reservoir, not from constant self-sacrifice. Me-time allows you to reconnect with yourself outside of your parenting role.',
        benefits: [
          'Reduces parental stress and irritability',
          'Increases patience and presence with children',
          'Helps maintain your personal identity beyond parenting',
          'Improves overall mental health and happiness',
          'Models healthy self-care for children to learn from'
        ],
        boundaryGuidance:
            'Schedule regular me-time in your calendar and treat it as non-negotiable. Start small with just 15-30 minutes if time is tight. Be specific about what you need during this time—complete solitude, a hobby, exercise, or social connection. Communicate clearly that this is protected time and establish what that means (e.g., no interruptions unless it\'s an emergency). Consider trading me-time with your partner so both of you get regular breaks.',
        partnerConsiderations:
            'Your partner may feel excluded when you prioritize alone time, especially if they don\'t understand its importance to your well-being. Share how me-time benefits not just you but the whole family through your improved mood and energy. Encourage your partner to also take regular me-time, creating a culture of mutual support for individual needs. Be transparent about your me-time plans rather than making last-minute announcements that might feel like rejection.',
        avoidBehaviors: [
          'Constantly checking your phone during me-time',
          'Filling me-time with productivity tasks or chores',
          'Canceling me-time whenever family demands arise',
          'Using me-time to complain or ruminate about problems',
          'Feeling obligated to "earn" me-time through excessive productivity'
        ],
        selfValidation:
            'Taking time for yourself doesn\'t make you a selfish parent—it makes you a sustainable one. The quality of your parenting matters more than the quantity of time spent parenting. Your children benefit from seeing you as a whole person with needs and interests beyond caring for them. Remember that airplane safety rule: put on your own oxygen mask before assisting others. By caring for yourself, you\'re teaching your children the importance of self-care and healthy boundaries.',
        readMoreUrl: null,
        selfCareTileId: '2',
      ),
      SelfCareDetails(
        id: '3',
        note:
            'Parental burnout is a state of physical, emotional, and mental exhaustion caused by chronic parenting stress. Unlike regular fatigue, burnout doesn\'t resolve with a good night\'s sleep. It develops gradually when parenting demands consistently outweigh available resources and support. Recognizing and addressing burnout is crucial for your well-being and your ability to parent effectively.',
        benefits: [
          'Prevents serious physical and mental health consequences',
          'Improves your relationship with your children',
          'Reduces parental irritability and emotional reactivity',
          'Increases your capacity to enjoy parenting again',
          'Protects children from the effects of parental stress'
        ],
        boundaryGuidance:
            'When experiencing burnout, you need to establish firm boundaries around your capacity. Learn to say no to additional responsibilities or commitments, even when they seem important. Delegate tasks whenever possible, both at home and work. Temporarily lower standards in less critical areas (e.g., housekeeping) to create recovery space. Communicate clearly to family members that you need additional support during this time.',
        partnerConsiderations:
            'Your partner may not fully understand the severity of burnout if they haven\'t experienced it. Share educational resources to help them recognize it as a legitimate condition, not just ordinary stress. Be specific about what support you need rather than assuming they\'ll know. Consider couples counseling if burnout is significantly affecting your relationship. Remember that burnout can be contagious in relationships, so supporting each other\'s well-being benefits you both.',
        avoidBehaviors: [
          'Using substances or unhealthy coping mechanisms to manage burnout',
          'Isolating yourself completely from support systems',
          'Pushing through burnout without making significant changes',
          'Blaming yourself for experiencing burnout',
          'Waiting until crisis point before seeking professional help'
        ],
        selfValidation:
            'Experiencing burnout doesn\'t mean you\'re failing as a parent—it means you\'re human with finite resources facing significant demands. Parenting is one of the most challenging roles; feeling overwhelmed at times is normal. Recovery from burnout requires real changes, not just positive thinking. You deserve support and understanding during this difficult time. Addressing your burnout is ultimately an act of love for both yourself and your family.',
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
        selfCareTileId: '3',
      ),
      SelfCareDetails(
        id: '4',
        note:
            'Mindful parenting involves bringing conscious awareness to your interactions with your children, responding thoughtfully rather than reacting automatically. It\'s about being fully present with your child in the moment, noticing your own thoughts and emotions without judgment, and approaching parenting challenges with compassion for both yourself and your child.',
        benefits: [
          'Reduces parental stress and automatic reactions',
          'Strengthens parent-child connection and trust',
          'Improves conflict resolution and communication',
          'Increases parental satisfaction and joy',
          'Helps children develop emotional regulation skills'
        ],
        boundaryGuidance:
            'Even mindful parents need boundaries. Set aside specific times for mindfulness practice that are protected from interruptions. Create a signal with family members for when you need a moment to pause and regulate before responding to a situation. Establish boundaries around activities that make mindfulness especially difficult, like multitasking or excessive screen time. Remember that mindfulness itself involves recognizing your limits and honoring them.',
        partnerConsiderations:
            'Invite your partner to learn about mindful parenting alongside you, making it a shared value rather than something only one parent practices. Avoid judging your partner\'s parenting style through the lens of mindfulness; this creates division rather than growth. Share specific mindfulness practices that have helped you, offering them as options rather than prescriptions. Practice mindful listening with your partner, giving them your full attention during conversations.',
        avoidBehaviors: [
          'Using mindfulness as a way to suppress or deny difficult emotions',
          'Becoming rigid about mindfulness practice or turning it into another "should"',
          'Judging yourself harshly when you react unmindfully',
          'Expecting mindfulness to immediately solve parenting challenges',
          'Using mindfulness terminology to dismiss your child\'s experiences'
        ],
        selfValidation:
            'Mindfulness is a practice, not perfection. Every parent has unmindful moments; noticing them is actually part of being mindful. Your awareness is growing even when it feels like you\'re not making progress. Small moments of mindfulness throughout the day make a difference—you don\'t need hour-long meditation sessions to benefit. The most powerful mindfulness practice is self-compassion when you fall short of your ideals.',
        readMoreUrl: null,
        selfCareTileId: '4',
      ),
      SelfCareDetails(
        id: '5',
        note:
            'Clearly expressing your needs is fundamental to maintaining healthy relationships and personal well-being. Many parents, especially mothers, are conditioned to prioritize others\' needs at the expense of their own. Learning to communicate your needs effectively helps prevent resentment, reduces stress, and creates more authentic connections with your partner and family members.',
        benefits: [
          'Prevents misunderstandings and unmet expectations',
          'Reduces resentment and passive-aggressive behavior',
          'Models healthy communication for children',
          'Increases likelihood of getting appropriate support',
          'Builds deeper intimacy and trust in relationships'
        ],
        boundaryGuidance:
            'When communicating needs, distinguish between requests and demands. Use clear, specific language about what you need rather than hinting or expecting others to read your mind. Establish regular check-ins with your partner to discuss needs before they become urgent. Set boundaries around how needs are expressed—avoiding blame, criticism, or bringing up needs during conflicts. Remember that you have the right to express needs even if they can\'t always be met immediately.',
        partnerConsiderations:
            'Your partner may feel overwhelmed or defensive when you start expressing needs more clearly, especially if this represents a change in your relationship dynamic. Approach conversations about needs during calm moments, using "I" statements rather than accusations. Acknowledge and appreciate when your partner does meet your needs. Be equally interested in understanding and meeting their needs, creating reciprocity rather than a one-sided focus.',
        avoidBehaviors: [
          'Using indirect communication or "hinting" instead of clearly stating needs',
          'Framing personal needs as criticisms of your partner',
          'Apologizing for having needs or minimizing their importance',
          'Expecting your partner to anticipate your needs without communication',
          'Only expressing needs when you\'re already frustrated or angry'
        ],
        selfValidation:
            'Having needs doesn\'t make you needy—it makes you human. Your needs matter and deserve to be heard, even if they can\'t always be met exactly as you wish. Expressing needs is an act of trust and intimacy in relationships, not a burden on others. Remember that clearly communicating your needs is ultimately a gift to your relationships, preventing the distance that unspoken needs create over time.',
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
        selfCareTileId: '5',
      ),
      SelfCareDetails(
        id: '6',
        note:
            'A personal support network provides emotional sustenance, practical help, and diverse perspectives that no single relationship can offer. For parents, having reliable support is not a luxury but a necessity for sustainable family life. Building this network requires intentional effort but yields invaluable returns for your well-being and parenting capacity.',
        benefits: [
          'Reduces isolation and parenting stress',
          'Provides emergency backup and practical support',
          'Offers diverse perspectives on parenting challenges',
          'Creates opportunities for adult connection outside the parent role',
          'Expands your children\'s circle of trusted adults'
        ],
        boundaryGuidance:
            'Even within support networks, boundaries matter. Be clear about what kind of support you\'re seeking in different situations—whether it\'s emotional validation, practical help, or advice. Establish guidelines for when and how people can contact you, especially during family time. Learn to decline support that comes with strings attached or doesn\'t align with your values. Remember that healthy support networks involve reciprocity, but you can set boundaries around what you can offer others.',
        partnerConsiderations:
            'Your partner may feel threatened if they perceive your support network as replacing their role or undermining their importance. Share how different relationships meet different needs, with your partner still in a primary position. Invite your partner to develop their own support connections rather than relying solely on you. Consider which support people or groups might strengthen your relationship by supporting you as a couple.',
        avoidBehaviors: [
          'Limiting your support network to only people who parent exactly like you',
          'Neglecting to nurture supportive relationships until you\'re in crisis',
          'Avoiding vulnerability or always presenting a perfect image',
          'Maintaining toxic relationships out of obligation or history',
          'Relying exclusively on online support without in-person connections'
        ],
        selfValidation:
            'Seeking support is a sign of wisdom, not weakness. No parent was meant to raise children in isolation; human parenting evolved in community contexts. Different relationships fulfill different needs—no single person, including your partner, can meet all your support requirements. Building your support network is an investment in your family\'s well-being, not a diversion from it. You deserve a village, even in our individualistic culture.',
        readMoreUrl: null,
        selfCareTileId: '6',
      ),
      SelfCareDetails(
        id: '7',
        note:
            'Self-compassion means treating yourself with the same kindness and understanding you would offer a good friend during difficult times. For parents, who often face intense self-criticism and impossible standards, self-compassion is particularly vital. It involves three components: self-kindness versus self-judgment, common humanity versus isolation, and mindfulness versus over-identification with emotions.',
        benefits: [
          'Reduces parental guilt, shame, and perfectionism',
          'Improves resilience during parenting challenges',
          'Enhances emotional availability for children',
          'Decreases anxiety, depression, and stress',
          'Models healthy self-relationship for children'
        ],
        boundaryGuidance:
            'Self-compassion requires boundaries around self-criticism. Notice when your inner critic becomes activated and create a pause before believing its messages. Limit exposure to people, social media, or content that triggers comparison or inadequacy. Establish a personal policy of speaking to yourself as respectfully as you would speak to a friend. Set boundaries with others who reinforce your self-critical tendencies.',
        partnerConsiderations:
            'Your partner may unintentionally reinforce your self-criticism through well-intentioned "helpful" comments or solutions. Share with them how specific types of responses either support or undermine your self-compassion practice. Notice patterns of mutual criticism in your relationship that might be addressed together. Recognize that your partner may struggle with self-compassion too; consider it a shared growth area rather than a personal failing.',
        avoidBehaviors: [
          'Confusing self-compassion with self-indulgence or selfishness',
          'Using self-compassion selectively, only for certain "acceptable" mistakes',
          'Practicing self-compassion only in your mind without changing behaviors',
          'Setting impossible standards then offering self-compassion when you fail',
          'Using self-criticism as motivation while reserving compassion for results'
        ],
        selfValidation:
            'Your worth is not determined by your parenting performance. All parents make mistakes; this is how humans learn and grow. Your struggles do not separate you from other parents—they connect you through shared human experience. Self-compassion isn\'t self-pity or giving up—it\'s providing yourself the emotional support needed to keep trying. Remember that your children benefit more from seeing you practice self-compassion than from witnessing "perfect" parenting.',
        readMoreUrl:
            'https://www.googleapis.com/blogger/v3/blogs/2326163593579302592/posts/5147619818938107408',
        selfCareTileId: '7',
      ),
      SelfCareDetails(
        id: '8',
        note:
            'Digital overwhelm occurs when technology consumption exceeds our capacity to process information meaningfully, leading to stress, decreased focus, and diminished presence. Parents face unique digital challenges—managing their own technology use while guiding children\'s relationship with devices. Creating intentional digital boundaries helps reclaim attention for what matters most.',
        benefits: [
          'Improves quality of attention and presence with family',
          'Reduces anxiety and information-related stress',
          'Enhances sleep quality and quantity',
          'Creates more time for meaningful activities',
          'Models healthy technology habits for children'
        ],
        boundaryGuidance:
            'Establish tech-free zones in your home, particularly bedrooms and dining areas. Create specific time boundaries for technology use, such as no screens during the first hour after waking or the last hour before sleep. Use technology tools to manage technology—screen time limits, app blockers, and notification settings. Regularly audit your digital life, unsubscribing, unfollowing, and deleting apps that create more stress than value.',
        partnerConsiderations:
            'Digital boundaries often need to be negotiated with partners, as mismatched technology habits can create relationship tension. Discuss how technology affects your connection and co-develop family technology guidelines together. Be sensitive to different technology needs; your partner may use digital tools differently for work or relaxation. Avoid criticizing your partner\'s technology use; instead, focus on the positive vision of what more presence could bring to your relationship.',
        avoidBehaviors: [
          'Creating rigid technology rules that ignore practical needs',
          'Using technology as an escape from family stress without addressing underlying issues',
          'Having different standards for your technology use versus your children\'s',
          'Constantly checking devices while claiming to be "just working"',
          'Using digital distraction to avoid difficult emotions or conversations'
        ],
        selfValidation:
            'Setting digital boundaries doesn\'t mean rejecting technology—it means using it intentionally rather than compulsively. Your attention is valuable and limited; being selective about where you direct it isn\'t antisocial, it\'s wise. Digital boundaries may initially trigger FOMO (fear of missing out), but they ultimately create JOMO (joy of missing out) as you reconnect with in-person experiences. Remember that no one at the end of life wishes they had spent more time scrolling.',
        readMoreUrl: null,
        selfCareTileId: '8',
      ),
    ];
  }
}
