class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    
    // ⏰ Wait 3 seconds, then navigate using NAMED ROUTE
    Timer(const Duration(seconds: 3), () {
      // 👇 THIS IS HOW YOU USE THE ROUTER!
      Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 😊 Row of colorful emoji circles
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildEmojiCircle('😊', Colors.yellow.shade600),
                const SizedBox(width: 12),
                _buildEmojiCircle('😌', Colors.teal.shade300),
                const SizedBox(width: 12),
                _buildEmojiCircle('😐', Colors.grey.shade400),
                const SizedBox(width: 12),
                _buildEmojiCircle('😕', Colors.pink.shade300),
                const SizedBox(width: 12),
                _buildEmojiCircle('😢', Colors.red.shade700),
              ],
            ),
            const SizedBox(height: 30),
            
            // 📝 App name
            const Text(
              'MindLog',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Track Your Mood Daily',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmojiCircle(String emoji, Color color) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(emoji, style: const TextStyle(fontSize: 28)),
      ),
    );
  }
}
