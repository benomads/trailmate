import '../models/trail.dart';
import '../models/partner.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../models/group_hike.dart';

class MockData {
  static final List<Trail> trails = [
    Trail(
      id: 1,
      name: "Кокшетау Тауы",
      location: "Акмола область, Казахстан",
      difficulty: "Moderate",
      distance: "8.5",
      duration: "3-4 часа",
      rating: 4.8,
      participants: 24,
      description:
          "Красивый маршрут в горах с потрясающими видами. Увидите жайлау, хребты, можно сделать фотографии ели и природы.",
      tags: ["Горные виды", "Фотография", "Дикая природа"],
      aiRecommendation:
          "Отлично подходит для вашего среднего уровня подготовки и интересов в фотографии!",
      imageUrl:
          "https://images.unsplash.com/photo-1686644639739-9e22b9d49b1f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb3VudGFpbiUyMGhpa2luZyUyMHRyYWlsJTIwbmF0dXJlfGVufDF8fHx8MTc1OTIwNTA3M3ww&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    Trail(
      id: 2,
      name: "Тропа Большого Алматинского озера",
      location: "Алматы, Казахстан",
      difficulty: "Easy",
      distance: "5.2",
      duration: "2-3 часа",
      rating: 4.6,
      participants: 18,
      description:
          "Семейный маршрут вокруг живописного высокогорного озера. Идеально для пикника и рыбалки.",
      tags: ["Озеро", "Семейный", "Пикник"],
      aiRecommendation:
          "Идеально для начинающих! Красивое место для отдыха с семьей.",
      imageUrl:
          "https://images.unsplash.com/photo-1501785888041-af3ef285b470?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHw1fHxsYWtlJTIwaGlraW5nfGVufDF8fHx8MTc1OTIwNTA3M3ww&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    Trail(
      id: 3,
      name: "Восхождение на пик Талгар",
      location: "Алматинская область, Казахстан",
      difficulty: "Hard",
      distance: "12.8",
      duration: "6-8 часов",
      rating: 4.9,
      participants: 8,
      description:
          "Сложный маршрут на вершину с техническими участками и потрясающими панорамными видами.",
      tags: ["Вершина", "Вызов", "Панорама"],
      aiRecommendation:
          "Продвинутый маршрут для опытных туристов, ищущих приключений!",
      imageUrl:
          "https://images.unsplash.com/photo-1464207687429-7505649dae38?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwzfHxtb3VudGFpbiUyMHN1bW1pdHxlbnwxfHx8fDE3NTkyMDUwNzN8MA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
  ];

  static final List<Partner> partners = [
    Partner(
      id: 1,
      name: "Айгерім Телеуова",
      age: 28,
      location: "Алматы, Казахстан",
      rating: 4.9,
      hikeCount: 47,
      experience: "Advanced",
      interests: [
        "Горные походы",
        "Фотография",
        "Наблюдение за дикой природой",
      ],
      upcomingHikes: ["Кокшетау Тауы", "БАО маршрут"],
      compatibility: 95,
      lastActive: "2 часа назад",
      bio:
          "Таү саунджерімен жазады кататі фотографє. Таблизат әулескілэқың іздемін.",
      avatar: "АТ",
    ),
    Partner(
      id: 2,
      name: "Дмитрий Волков",
      age: 32,
      location: "Астана, Казахстан",
      rating: 4.8,
      hikeCount: 63,
      experience: "Intermediate",
      interests: ["Альпинизм", "Кемпинг", "Трейлраннинг"],
      upcomingHikes: ["Боровое"],
      compatibility: 87,
      lastActive: "1 день назад",
      bio:
          "Ищу компанию для походов выходного дня. Люблю горы и активный отдых!",
      avatar: "ДВ",
    ),
    Partner(
      id: 3,
      name: "Елена Смирнова",
      age: 25,
      location: "Караганда, Казахстан",
      rating: 4.7,
      hikeCount: 29,
      experience: "Beginner",
      interests: ["Фотография природы", "Птицы", "Легкие тропы"],
      upcomingHikes: ["Каркаралы"],
      compatibility: 82,
      lastActive: "Активна сейчас",
      bio:
          "Новичок в походах, но очень хочу исследовать природу Казахстана! Ищу терпеливых путишественников.",
      avatar: "ЕС",
    ),
  ];

  static final List<GroupHike> groupHikes = [
    GroupHike(
      id: 1,
      title: "Выходные воины - Восхождение на Кокшетау",
      date: "2-3 ноября 2024",
      spotsAvailable: 3,
      organizer: "Айгерім Телеуова",
      organizerAvatar: "АТ",
      organizerRating: 4.9,
      difficulty: "Hard",
      location: "Акмола область",
    ),
    GroupHike(
      id: 2,
      title: "Рассветный поход - БАО",
      date: "28 октября 2024",
      spotsAvailable: 5,
      organizer: "Дмитрий Волков",
      organizerAvatar: "ДВ",
      organizerRating: 4.8,
      difficulty: "Easy",
      location: "Алматы",
    ),
  ];

  static final List<Product> products = [
    Product(
      id: 1,
      name: "Рюкзак Summit Pro 40л",
      brand: "Mountain Gear",
      price: 159.99,
      originalPrice: 199.99,
      rating: 4.8,
      reviews: 124,
      category: "Рюкзаки",
      condition: "New",
      features: ["Водонепроницаемый", "Легкий", "Эргономичный"],
      seller: Seller(
        name: "Магазин горного снаряжения",
        type: "Shop",
        location: "Алматы, Казахстан",
        rating: 4.9,
      ),
      aiRecommendation:
          "Идеальный размер для ваших однодневных и многодневных походов!",
      imageUrl:
          "https://images.unsplash.com/photo-1622260614927-2cd828a0ed69?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxoaWtpbmclMjBiYWNrcGFja3xlbnwxfHx8fDE3NTkyMDUwNzN8MA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    Product(
      id: 2,
      name: "Треккинговые ботинки TrailRunner Pro",
      brand: "OutdoorX",
      price: 189.99,
      originalPrice: 249.99,
      rating: 4.9,
      reviews: 89,
      category: "Обувь",
      condition: "New",
      features: [
        "Водонепроницаемые",
        "Поддержка голеностопа",
        "Подошва Vibram",
      ],
      seller: Seller(
        name: "Магазин для туристов",
        type: "Shop",
        location: "Астана, Казахстан",
        rating: 4.8,
      ),
      aiRecommendation:
          "Отличная поддержка голеностопа для горных троп, которые вы любите!",
      imageUrl:
          "https://images.unsplash.com/photo-1542834281-0de3e5c4e93f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwyfHxoaWtpbmclMjBib290c3xlbnwxfHx8fDE3NTkyMDUwNzN8MA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    Product(
      id: 3,
      name: "Всепогодная куртка для походов",
      brand: "Alpine",
      price: 129.99,
      originalPrice: null,
      rating: 4.7,
      reviews: 56,
      category: "Одежда",
      condition: "Like New",
      features: ["Дышащая", "Водонепроницаемая", "Компактная"],
      seller: Seller(
        name: "Иван Петров",
        type: "Individual",
        location: "Караганда, Казахстан",
        rating: 4.9,
      ),
      aiRecommendation: "Отлично подходит для непредсказуемой горной погоды!",
      imageUrl:
          "https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxvdXRkb29yJTIwamFja2V0fGVufDF8fHx8MTc1OTIwNTA3M3ww&ixlib=rb-4.1.0&q=80&w=1080",
    ),
  ];

  static final UserProfile userProfile = UserProfile(
    name: "Ақжол Егінбай",
    experience: "Средний уровень",
    level: 12,
    location: "Алматы, Казахстан",
    memberSince: "Янв 2022",
    bio:
        "Энтузиаст гор и любитель фотографии. Всегда ищу новые тропы для исследования!",
    avatar: "АЕ",
    stats: UserStats(
      totalHikes: 47,
      totalDistance: 342.5,
      totalElevation: 25680,
      hikingDays: 89,
    ),
    goals: [
      Goal(title: "Пройти 500 км в этом году", current: 342, target: 500),
      Goal(title: "Завершить 5 новых троп", current: 3, target: 5),
      Goal(title: "Достичь 50 походов", current: 47, target: 50),
    ],
    recentHikes: [
      RecentHike(
        name: "Кокшетау Тауы",
        date: "20 окт 2024",
        distance: "8.5 км",
        duration: "3ч 45м",
        elevation: 680,
        photos: 24,
        partners: ["Айгерім Т.", "Дмитрий В."],
      ),
      RecentHike(
        name: "БАО маршрут",
        date: "15 окт 2024",
        distance: "5.2 км",
        duration: "2ч 15м",
        elevation: 320,
        photos: 18,
        partners: ["Елена С."],
      ),
      RecentHike(
        name: "Пик Талгар",
        date: "8 окт 2024",
        distance: "12.8 км",
        duration: "7ч 20м",
        elevation: 1240,
        photos: 42,
        partners: ["Айгерім Т."],
      ),
    ],
    achievements: [
      Achievement(
        name: "Исследователь гор",
        icon: "mountain",
        level: 3,
        earned: true,
      ),
      Achievement(name: "Эко-воин", icon: "leaf", level: 2, earned: true),
      Achievement(
        name: "Эксперт по безопасности",
        icon: "shield",
        level: 4,
        earned: true,
      ),
      Achievement(
        name: "Социальный турист",
        icon: "users",
        level: 2,
        earned: true,
      ),
      Achievement(
        name: "Фотограф природы",
        icon: "camera",
        level: 1,
        earned: false,
      ),
      Achievement(
        name: "Коллекционер вершин",
        icon: "flag",
        level: 1,
        earned: false,
      ),
    ],
    favoriteTrail: "Кокшетау Тауы",
    favoriteTrailVisits: 8,
  );
}
