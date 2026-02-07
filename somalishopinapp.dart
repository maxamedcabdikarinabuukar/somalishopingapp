import 'package:flutter/material.dart';

// --------------------------------------------------------------------------
// 1. DATA MODEL (Xogta Shirkadaha)
// --------------------------------------------------------------------------
class Company {
  final String name;
  final String logo;
  final String category;
  final Color themeColor;
  final String promo;

  Company({
    required this.name,
    required this.logo,
    required this.category,
    required this.themeColor,
    required this.promo,
  });
}

List<Company> somaliCompanies = [
  Company(name: "Hormuud", logo: "📱", category: "Telecom", themeColor: Colors.green, promo: "4G+ Isku xirka ugu fiican"),
  Company(name: "Dahabshiil", logo: "💰", category: "Banking", themeColor: Colors.red, promo: "Xawaaladda ugu kalsoonida badan"),
  Company(name: "Premier Bank", logo: "🏦", category: "Finance", themeColor: Colors.blue.shade900, promo: "Mastercard & Visa Support"),
  Company(name: "Safari Mall", logo: "🛍️", category: "Shopping", themeColor: Colors.orange, promo: "Qiimo dhimis 20% ah"),
  Company(name: "Salaam Bank", logo: "🏦", category: "Banking", themeColor: Colors.blue, promo: "Adeeg hufan oo online ah"),
];

// --------------------------------------------------------------------------
// 2. MAIN APP ENTRY
// --------------------------------------------------------------------------
void main() {
  runApp(SomaliShopApp());
}

class SomaliShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Somali Online Shop',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      home: LoginScreen(), // Wuxuu ka bilaabanayaa Login
    );
  }
}

// --------------------------------------------------------------------------
// 3. LOGIN SCREEN
// --------------------------------------------------------------------------
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Ku soo dhawaow 👋", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue.shade900)),
            SizedBox(height: 10),
            Text("Gali lambarkaaga si aad u bilowdo adeegga.", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 40),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.blue.shade100)),
              child: TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Padding(padding: EdgeInsets.symmetric(vertical: 14), child: Text("🇸🇴 +252 ", style: TextStyle(fontWeight: FontWeight.bold))),
                  hintText: "61xxxxxxx",
                ),
              ),
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade800, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen())),
                child: Text("Soo Gal", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------------------------------
// 4. HOME SCREEN
// --------------------------------------------------------------------------
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("Somali Online Shop", style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(15)),
                child: TextField(decoration: InputDecoration(hintText: "Raadi shirkad ama alaab...", border: InputBorder.none, icon: Icon(Icons.search))),
              ),
              SizedBox(height: 25),
              Text("Shirkadaha", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 15),
              Container(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: somaliCompanies.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(color: somaliCompanies[index].themeColor.withOpacity(0.1), shape: BoxShape.circle),
                          child: Text(somaliCompanies[index].logo, style: TextStyle(fontSize: 25)),
                        ),
                        Text(somaliCompanies[index].name, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Text("Dalabyada Maanta", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 15),
              ...somaliCompanies.map((company) => buildCard(context, company)).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCard(BuildContext context, Company company) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(company: company))),
      child: Hero(
        tag: company.name,
        child: Card(
          margin: EdgeInsets.only(bottom: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: ListTile(
            leading: CircleAvatar(backgroundColor: company.themeColor, child: Text(company.logo)),
            title: Text(company.name, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(company.promo),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------------------------------
// 5. DETAILS SCREEN
// --------------------------------------------------------------------------
class DetailsScreen extends StatelessWidget {
  final Company company;
  DetailsScreen({required this.company});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Hero(
                tag: company.name,
                child: Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(color: company.themeColor.withOpacity(0.2), borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50), bottomRight: Radius.circular(50))),
                  child: Center(child: Text(company.logo, style: TextStyle(fontSize: 80))),
                ),
              ),
              Positioned(top: 40, left: 20, child: BackButton()),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(company.name, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text("Qaybta: ${company.category}", style: TextStyle(fontSize: 16, color: Colors.blue)),
                SizedBox(height: 20),
                Text("Kani waa mockup loogu talagalay shirkadda ${company.name}. Waxaad halkan ka heli kartaa adeegyadooda ugu dambeeyey iyo qiimo dhimis gaar ah oo loogu talagalay macaamiisha abka Somali Online Shop."),
                SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade900, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentScreen())),
                    child: Text("Hadda Iibso", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

// --------------------------------------------------------------------------
// 6. PAYMENT SCREEN (EVC Plus / Sahal)
// --------------------------------------------------------------------------
class PaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lacag Bixinta")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.phone_android, color: Colors.green),
              title: Text("EVC Plus"),
              subtitle: Text("Hormuud Telecom"),
              onTap: () => _finish(context),
            ),
            ListTile(
              leading: Icon(Icons.tap_and_play, color: Colors.blue),
              title: Text("Sahal"),
              subtitle: Text("Golis Telecom"),
              onTap: () => _finish(context),
            ),
          ],
        ),
      ),
    );
  }

  void _finish(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Lacagta waa lagaa gooyey, Waad ku mahadsantahay dalabkaaga!"), backgroundColor: Colors.green));
    Navigator.popUntil(context, (route) => route.isFirst);
  }
}
