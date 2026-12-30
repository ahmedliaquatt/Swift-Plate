import 'package:material_ui/material_ui.dart';
import 'package:swift_plate/view/login/login_screen.dart';
import 'package:swift_plate/view/widgets/custom_btn.dart';
import 'package:swift_plate/view/widgets/ui_helper.dart';

class OnBoardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final List<Widget> _pages = [
    OnBoardingContent(
      img: "assets/images/onboarding_1.png",
      title: "Order Food Faster",
      subTitle: "Discover delicious food nearby and get your favorite meals delivered in just a few taps.",
    ),
    OnBoardingContent(
      img: "assets/images/onboarding_2.png",
      title: "Track Your Delivery",
      subTitle: "Follow your order in real time and know exactly when your food will arrive.",
    ),
    OnBoardingContent(
      img: "assets/images/onboarding_3.png",
      title: "Find Food Near You",
      subTitle: "Explore nearby restaurants, discover great spots, and enjoy food just around the corner.",
    ),
  ];
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        itemCount: _pages.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) => _pages[index],
      ),

      floatingActionButton: CustomBtn(
        mWidth: 372,
        mHeight: 60,
        text: _currentIndex == _pages.length - 1 ? "Get Started" : "Next",
        onTap: () {
          if (_currentIndex < _pages.length - 1) {
            _pageController.nextPage(
              duration: Duration(milliseconds: 1000),
              curve: Curves.easeIn,
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
            );
          }
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class OnBoardingContent extends StatelessWidget {
  final String img;
  final String title;
  final String subTitle;
  const new({
    super.key,
    required this.img,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(img),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              UiHelper.customText(
                text: title,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: UiHelper.customText(
              text: subTitle,
              fontSize: 16,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
