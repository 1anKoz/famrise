enum BeforeChildStep {
  introduction,
  livingConditions,
  finance,
  healthcare,
  diet,
  babyGear,
  babyProofingTheHouse,
  paperwork,
  workout,
  sexEducation,
  planningTheBirth,
  prepareYourFamily,
  //TODO: think of a better name
  finishYourBags, // or projects or sth
  createMemories,
  attendParentingClasses,
  lifehacks,
  takeCareOfYourself,
  findParentingPals,
  theFirstWeek
}

class BeforeChildStepValues {
  static const Map<BeforeChildStep, String> names = {
    BeforeChildStep.introduction: "Introduction",
    BeforeChildStep.livingConditions: "Living Conditions",
    BeforeChildStep.finance: "Finance",
    BeforeChildStep.healthcare: "Healthcare",
    BeforeChildStep.diet: "Diet",
    BeforeChildStep.babyGear: "Baby Gear",
    BeforeChildStep.babyProofingTheHouse: "Baby Proofing The House",
    BeforeChildStep.paperwork: "Paperwork",
    BeforeChildStep.workout: "Workout",
    BeforeChildStep.sexEducation: "Sex education",
    BeforeChildStep.planningTheBirth: "Planning the Birth",
    BeforeChildStep.prepareYourFamily: "Prepare your family",
    BeforeChildStep.finishYourBags: "Finish your bags",
    BeforeChildStep.createMemories: "Create Memories",
    BeforeChildStep.attendParentingClasses: "Attend Parenting Classes",
    BeforeChildStep.lifehacks: "Lifehacks",
    BeforeChildStep.takeCareOfYourself: "Take care of yourself",
    BeforeChildStep.findParentingPals: "Find Parenting Pals",
    BeforeChildStep.theFirstWeek: "The First Week",
  };

  static const Map<BeforeChildStep, String> imageUrls = {
    BeforeChildStep.introduction:
        'https://img.freepik.com/free-vector/parenthood-concept-illustration_114360-1730.jpg',
    BeforeChildStep.livingConditions:
        'https://img.freepik.com/free-vector/housewarming-party-concept-illustration_114360-1732.jpg',
    BeforeChildStep.finance:
        'https://img.freepik.com/free-vector/financial-planning-concept-illustration_114360-1733.jpg',
    BeforeChildStep.healthcare:
        'https://img.freepik.com/free-vector/healthcare-concept-illustration_114360-1734.jpg',
    BeforeChildStep.diet:
        'https://img.freepik.com/free-vector/nutrition-concept-illustration_114360-1735.jpg',
    BeforeChildStep.babyGear:
        'https://img.freepik.com/free-vector/baby-care-concept-illustration_114360-1736.jpg',
    BeforeChildStep.babyProofingTheHouse:
        'https://img.freepik.com/free-vector/baby-proofing-house-concept-illustration_114360-1737.jpg',
    BeforeChildStep.paperwork:
        'https://img.freepik.com/free-vector/paperwork-concept-illustration_114360-1738.jpg',
    BeforeChildStep.workout:
        'https://img.freepik.com/free-vector/workout-concept-illustration_114360-1739.jpg',
    BeforeChildStep.sexEducation:
        'https://img.freepik.com/free-vector/hand-drawn-sperm-cartoon-illustration_23-2151311312.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
    BeforeChildStep.planningTheBirth:
        'https://img.freepik.com/free-vector/birth-planning-concept-illustration_114360-1740.jpg',
    BeforeChildStep.prepareYourFamily:
        'https://img.freepik.com/free-vector/family-preparation-concept-illustration_114360-1741.jpg',
    BeforeChildStep.finishYourBags:
        'https://img.freepik.com/free-vector/bag-packing-concept-illustration_114360-1742.jpg',
    BeforeChildStep.createMemories:
        'https://img.freepik.com/free-vector/memory-creation-concept-illustration_114360-1743.jpg',
    BeforeChildStep.attendParentingClasses:
        'https://img.freepik.com/free-vector/parenting-classes-concept-illustration_114360-1744.jpg',
    BeforeChildStep.lifehacks:
        'https://img.freepik.com/free-vector/life-hacks-concept-illustration_114360-1745.jpg',
    BeforeChildStep.takeCareOfYourself:
        'https://img.freepik.com/free-vector/self-care-concept-illustration_114360-1746.jpg',
    BeforeChildStep.findParentingPals:
        'https://img.freepik.com/free-vector/parenting-friends-concept-illustration_114360-1747.jpg',
    BeforeChildStep.theFirstWeek:
        'https://img.freepik.com/free-vector/first-week-concept-illustration_114360-1748.jpg',
  };
}
