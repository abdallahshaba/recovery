import 'package:recovery_companion/models/skill_model.dart';

class SkillsData {
  static List<SkillModel> getAllSkills() {
    return [
      // اليقظة الذهنية
      SkillModel(
        id: 'mindful_1',
        title: 'التأمل الواعي',
        module: 'اليقظة الذهنية',
        description: 'ممارسة التأمل للحظة الحالية بدون حكم',
        steps: [
          'اجلس في مكان هادئ ومريح',
          'أغلق عينيك أو اخفضهما قليلاً',
          'ركز على تنفسك الطبيعي',
          'لاحظ الأفكار دون التعلق بها',
          'عُد بلطف إلى التنفس عند التشتت',
        ],
      ),
      SkillModel(
        id: 'mindful_2',
        title: 'مراقبة التنفس',
        module: 'اليقظة الذهنية',
        description: 'التركيز على التنفس كوسيلة للتواجد في اللحظة',
        steps: [
          'خذ نفساً عميقاً من الأنف',
          'احتفظ بالهواء لثانيتين',
          'أخرج الهواء ببطء من الفم',
          'لاحظ الأحاسيس أثناء التنفس',
          'كرر لمدة 5 دقائق',
        ],
      ),
      SkillModel(
        id: 'mindful_3',
        title: 'مسح الجسم',
        module: 'اليقظة الذهنية',
        description: 'الوعي بأحاسيس الجسم المختلفة',
        steps: [
          'استلقِ بشكل مريح',
          'ابدأ من أصابع القدمين',
          'لاحظ الأحاسيس في كل جزء',
          'تحرك تدريجياً للأعلى',
          'أنهِ بالرأس والوجه',
        ],
      ),
      
      // تحمل الضيق
      SkillModel(
        id: 'distress_1',
        title: 'مهارة TIPP',
        module: 'تحمل الضيق',
        description: 'تقنية سريعة لتهدئة الجهاز العصبي',
        steps: [
          'Temperature: غيّر حرارة الوجه (ماء بارد)',
          'Intense Exercise: تمرين مكثف لدقائق',
          'Paced Breathing: تنفس منظم ومنضبط',
          'Progressive Relaxation: استرخاء العضلات تدريجياً',
        ],
      ),
      SkillModel(
        id: 'distress_2',
        title: 'الإلهاء الصحي',
        module: 'تحمل الضيق',
        description: 'تحويل الانتباه بطريقة صحية',
        steps: [
          'اختر نشاطاً ممتعاً',
          'ركز بشكل كامل عليه',
          'استخدم حواسك الخمس',
          'استمر حتى تهدأ المشاعر',
        ],
      ),
      SkillModel(
        id: 'distress_3',
        title: 'التأريض الحسي',
        module: 'تحمل الضيق',
        description: 'تقنية 5-4-3-2-1 للعودة للواقع',
        steps: [
          '5 أشياء تراها',
          '4 أشياء تلمسها',
          '3 أشياء تسمعها',
          'شيئان تشمهما',
          'شيء واحد تتذوقه',
        ],
      ),
      
      // تنظيم المشاعر
      SkillModel(
        id: 'emotion_1',
        title: 'التعرف على المشاعر',
        module: 'تنظيم المشاعر',
        description: 'فهم وتسمية المشاعر بدقة',
        steps: [
          'توقف وانتبه لمشاعرك',
          'سمِّ الشعور بدقة',
          'حدد شدة الشعور (1-10)',
          'لاحظ الأفكار المرافقة',
          'تقبل المشاعر دون حكم',
        ],
      ),
      SkillModel(
        id: 'emotion_2',
        title: 'الفعل المعاكس',
        module: 'تنظيم المشاعر',
        description: 'التصرف عكس الدافع العاطفي',
        steps: [
          'حدد الشعور والدافع',
          'اسأل: هل الدافع مبرر؟',
          'إذا لم يكن مبرراً، افعل العكس',
          'استمر حتى يتغير الشعور',
        ],
      ),
      SkillModel(
        id: 'emotion_3',
        title: 'بناء تجارب إيجابية',
        module: 'تنظيم المشاعر',
        description: 'زيادة المشاعر الإيجابية في الحياة',
        steps: [
          'خطط لنشاط ممتع يومياً',
          'شارك بشكل كامل فيه',
          'كن حاضراً في اللحظة',
          'تجنب القلق حول المستقبل',
        ],
      ),
      
      // الفعالية الشخصية
      SkillModel(
        id: 'interpersonal_1',
        title: 'مهارة DEAR MAN',
        module: 'الفعالية الشخصية',
        description: 'طلب ما تريد بفعالية',
        steps: [
          'Describe: صف الموقف',
          'Express: عبّر عن مشاعرك',
          'Assert: اطلب ما تريد بوضوح',
          'Reinforce: عزز طلبك',
          'Mindful: كن واعياً',
          'Appear: اظهر بثقة',
          'Negotiate: تفاوض إذا لزم الأمر',
        ],
      ),
      SkillModel(
        id: 'interpersonal_2',
        title: 'مهارة GIVE',
        module: 'الفعالية الشخصية',
        description: 'الحفاظ على العلاقات',
        steps: [
          'Gentle: كن لطيفاً',
          'Interested: أظهر اهتمامك',
          'Validate: تقبّل مشاعر الآخر',
          'Easy manner: استخدم أسلوباً سهلاً',
        ],
      ),
      SkillModel(
        id: 'interpersonal_3',
        title: 'مهارة FAST',
        module: 'الفعالية الشخصية',
        description: 'الحفاظ على احترام الذات',
        steps: [
          'Fair: كن عادلاً',
          'Apologies: لا تعتذر زيادة عن اللزوم',
          'Stick to values: التزم بقيمك',
          'Truthful: كن صادقاً',
        ],
      ),
    ];
  }
}