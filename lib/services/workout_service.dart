import '../models/workout_model.dart';
import 'api_service.dart';
import '../models/remote_exercise_model.dart';

class WorkoutService {
  final ApiService apiService;

  WorkoutService(this.apiService);

  Future<List<WorkoutModel>> getWorkouts() async {
    return const [
      WorkoutModel(
        id: '1',
        name: 'تمرين الضغط',
        details: 'ضع يديك على الأرض بمستوى أوسع قليلًا من الكتفين. اخفض جسمك ببطء حتى يقترب صدرك من الأرض، ثم ادفع جسمك للأعلى مع الحفاظ على استقامة ظهرك.',
        durationMinutes: 10,
        targetMuscles: ['الصدر', 'الترايسبس', 'الكتف الأمامي'],
        sets: 3,
        reps: '12 تكرار',
      ),
      WorkoutModel(
        id: '2',
        name: 'تمرين القرفصاء',
        details: 'قف مع فتح القدمين بعرض الكتفين. اثنِ ركبتيك وادفع الوركين للخلف كأنك تجلس على كرسي، ثم عد إلى وضع الوقوف.',
        durationMinutes: 10,
        targetMuscles: ['الفخذ الأمامي', 'الأرداف', 'الفخذ الخلفي'],
        sets: 3,
        reps: '15 تكرار',
      ),
      WorkoutModel(
        id: '3',
        name: 'تمرين البلانك',
        details: 'استند على ساعديك وأطراف أصابع قدميك. حافظ على استقامة ظهرك وشد عضلات البطن، واثبت في هذا الوضع دون رفع أو خفض الوركين.',
        durationMinutes: 5,
        targetMuscles: ['البطن', 'عضلات الجذع', 'أسفل الظهر'],
        sets: 3,
        reps: '30 ثانية',
      ),
      WorkoutModel(
        id: '4',
        name: 'تمرين البطن',
        details: 'استلقِ على ظهرك مع ثني الركبتين ووضع القدمين على الأرض. ارفع الجزء العلوي من جسمك باستخدام عضلات البطن، ثم انزل ببطء.',
        durationMinutes: 10,
        targetMuscles: ['عضلات البطن', 'البطن العلوية'],
        sets: 3,
        reps: '15 تكرار',
      ),
      WorkoutModel(
        id: '5',
        name: 'تمرين الاندفاع الأمامي',
        details: 'قف باستقامة، ثم تقدم بإحدى قدميك إلى الأمام واثنِ الركبتين حتى ينخفض جسمك. ادفع بقدمك الأمامية للعودة، وكرر بالقدم الأخرى.',
        durationMinutes: 10,
        targetMuscles: ['الفخذ الأمامي', 'الأرداف', 'الفخذ الخلفي'],
        sets: 3,
        reps: '12 تكرار لكل ساق',
      ),
      WorkoutModel(
        id: '6',
        name: 'تمرين الجسر',
        details: 'استلقِ على ظهرك مع ثني الركبتين. ارفع الوركين للأعلى مع شد عضلات الأرداف، ثم اخفضهما ببطء مع التحكم في الحركة.',
        durationMinutes: 10,
        targetMuscles: ['الأرداف', 'الفخذ الخلفي', 'أسفل الظهر'],
        sets: 3,
        reps: '15 تكرار',
      ),
      WorkoutModel(
        id: '7',
        name: 'تمرين البيربي',
        details: 'ابدأ واقفًا، ثم انزل إلى وضع القرفصاء وضع يديك على الأرض. أرجع قدميك للخلف إلى وضع الضغط، ثم أعدهما للأمام وقف مرة أخرى.',
        durationMinutes: 10,
        targetMuscles: ['الصدر', 'الفخذين', 'الأرداف', 'الكتفين'],
        sets: 3,
        reps: '10 تكرارات',
      ),
      WorkoutModel(
        id: '8',
        name: 'تمرين القفز مع فتح الذراعين',
        details: 'قف مع ضم القدمين والذراعين بجانب جسمك. اقفز مع فتح القدمين ورفع الذراعين فوق الرأس، ثم اقفز للعودة إلى البداية.',
        durationMinutes: 10,
        targetMuscles: ['الساقين', 'الكتفين', 'عضلات القلب'],
        sets: 3,
        reps: '30 تكرار',
      ),
      WorkoutModel(
        id: '9',
        name: 'تمرين متسلق الجبال',
        details: 'ابدأ في وضع الضغط مع تثبيت اليدين على الأرض. اسحب ركبة نحو صدرك ثم بدل بين الساقين بحركة متتابعة مع الحفاظ على ثبات جسمك.',
        durationMinutes: 10,
        targetMuscles: ['البطن', 'الكتفين', 'الفخذين'],
        sets: 3,
        reps: '20 تكرار',
      ),
      WorkoutModel(
        id: '10',
        name: 'تمرين رفع الركبتين',
        details: 'قف باستقامة وارفع ركبتك اليمنى نحو صدرك، ثم اليسرى بالتبادل. حافظ على حركة منتظمة واستخدم ذراعيك للمساعدة.',
        durationMinutes: 10,
        targetMuscles: ['البطن', 'الفخذ الأمامي', 'عضلات القلب'],
        sets: 3,
        reps: '30 تكرار',
      ),
      WorkoutModel(
        id: '11',
        name: 'تمرين رفع السمانة',
        details: 'قف باستقامة مع وضع القدمين بعرض الوركين. ارفع كعبيك عن الأرض حتى تقف على أطراف أصابعك، ثم انزل ببطء.',
        durationMinutes: 10,
        targetMuscles: ['عضلات السمانة'],
        sets: 3,
        reps: '15 تكرار',
      ),
      WorkoutModel(
        id: '12',
        name: 'تمرين الجلوس على الحائط',
        details: 'استند بظهرك إلى الحائط وانزل حتى تصبح ركبتاك مثنيتين بزاوية قريبة من 90 درجة. حافظ على هذا الوضع مع تثبيت ظهرك.',
        durationMinutes: 5,
        targetMuscles: ['الفخذ الأمامي', 'الأرداف'],
        sets: 3,
        reps: '30 ثانية',
      ),
      WorkoutModel(
        id: '13',
        name: 'تمرين رفع الذراعين والقدمين',
        details: 'استلقِ على بطنك ومد ذراعيك أمامك. ارفع ذراعيك وساقيك قليلًا عن الأرض، ثم اخفضهما ببطء مع الحفاظ على التحكم.',
        durationMinutes: 10,
        targetMuscles: ['أسفل الظهر', 'الأرداف', 'الكتفين'],
        sets: 3,
        reps: '12 تكرار',
      ),
      WorkoutModel(
        id: '14',
        name: 'تمرين غطس الترايسبس',
        details: 'اجلس أمام مقعد ثابت وضع يديك على حافته. حرك جسمك للأمام واثنِ مرفقيك لخفض جسمك، ثم ادفع للأعلى للعودة.',
        durationMinutes: 10,
        targetMuscles: ['الترايسبس', 'الكتف الأمامي'],
        sets: 3,
        reps: '12 تكرار',
      ),
      WorkoutModel(
        id: '15',
        name: 'تمرين الضغط الواسع',
        details: 'اتخذ وضع الضغط مع فتح اليدين بمسافة أكبر من عرض الكتفين. اخفض صدرك نحو الأرض ثم ادفع جسمك للأعلى مع التحكم.',
        durationMinutes: 10,
        targetMuscles: ['الصدر', 'الكتف الأمامي', 'الترايسبس'],
        sets: 3,
        reps: '12 تكرار',
      ),
      WorkoutModel(
        id: '16',
        name: 'تمرين رفع الساقين',
        details: 'استلقِ على ظهرك ومد ساقيك. ارفعهما معًا ببطء، ثم اخفضهما دون ملامسة الأرض مع الحفاظ على شد عضلات البطن.',
        durationMinutes: 10,
        targetMuscles: ['البطن السفلية', 'عضلات الجذع'],
        sets: 3,
        reps: '12 تكرار',
      ),
      WorkoutModel(
        id: '17',
        name: 'تمرين القفز بالحبل',
        details: 'أمسك طرفي الحبل ومرره أسفل قدميك مع القفز بخفة. حافظ على حركة منتظمة وهبوط هادئ على مقدمة القدمين.',
        durationMinutes: 10,
        targetMuscles: ['عضلات الساقين', 'السمانة', 'الكتفين'],
        sets: 3,
        reps: 'دقيقة واحدة',
      ),
      WorkoutModel(
        id: '18',
        name: 'تمرين الضغط على الكتفين',
        details: 'أمسك دمبلين عند مستوى الكتفين. ادفعهما للأعلى حتى تمتد الذراعان، ثم اخفضهما ببطء إلى وضع البداية.',
        durationMinutes: 10,
        targetMuscles: ['الكتف الأمامي', 'الكتف الجانبي', 'الترايسبس'],
        sets: 3,
        reps: '12 تكرار',
      ),
    ];
  }

  Future<List<RemoteExerciseModel>> getRemoteExercises() async {
    final response = await apiService.get(
      'exerciseinfo/',
      queryParameters: {'limit': 10},
    );

    final rawResults = response['results'];

    if (rawResults is! List) {
      throw const FormatException('تنسيق بيانات التمارين المستلمة غير صحيح.');
    }

    final exercises = <RemoteExerciseModel>[];

    for (final item in rawResults) {
      if (item is! Map) continue;

      try {
        final exercise = RemoteExerciseModel.fromJson(
          Map<String, dynamic>.from(item),
        );

        exercises.add(exercise);
      } on FormatException {
        // Skip malformed exercise without failing the entire request.
        continue;
      } catch (error) {
        // Skip unexpected malformed records.
        continue;
      }
    }

    return exercises;
  }
}
