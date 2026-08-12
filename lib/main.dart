import 'package:flutter/material.dart';

void main() {
  runApp(const PokedexApp());
}

// ─────────────────────────────────────────────
// DATA MODEL
// ─────────────────────────────────────────────

class Pokemon {
  final int id;
  final String name;
  final String emoji;
  final List<String> types;
  final int hp, atk, def, spatk, spdef, spd;
  final String ability;
  final String evolusi;
  final List<String> weakness;
  final String role;
  final String desc;
  final List<String> partners;

  const Pokemon({
    required this.id,
    required this.name,
    required this.emoji,
    required this.types,
    required this.hp,
    required this.atk,
    required this.def,
    required this.spatk,
    required this.spdef,
    required this.spd,
    required this.ability,
    required this.evolusi,
    required this.weakness,
    required this.role,
    required this.desc,
    required this.partners,
  });
}

// ─────────────────────────────────────────────
// TYPE COLORS & ICONS
// ─────────────────────────────────────────────

const Map<String, Color> typeColors = {
  'Fire': Color(0xFFFF6B35),
  'Water': Color(0xFF4FC3F7),
  'Grass': Color(0xFF66BB6A),
  'Electric': Color(0xFFFFEE58),
  'Psychic': Color(0xFFF06292),
  'Ghost': Color(0xFF9575CD),
  'Dragon': Color(0xFF7C4DFF),
  'Dark': Color(0xFF78909C),
  'Steel': Color(0xFF90A4AE),
  'Poison': Color(0xFFAB47BC),
  'Rock': Color(0xFFA1887F),
  'Fighting': Color(0xFFEF5350),
  'Flying': Color(0xFF80DEEA),
  'Normal': Color(0xFFBDBDBD),
  'Ice': Color(0xFFB2EBF2),
  'Fairy': Color(0xFFF48FB1),
};

const Map<String, String> typeEmoji = {
  'Fire': '🔥', 'Water': '💧', 'Grass': '🌿', 'Electric': '⚡',
  'Psychic': '🔮', 'Ghost': '👻', 'Dragon': '🐉', 'Dark': '🌑',
  'Steel': '⚙️', 'Poison': '☠️', 'Rock': '🪨', 'Fighting': '💪',
  'Flying': '🕊️', 'Normal': '⚪', 'Ice': '❄️', 'Fairy': '🌸',
};

Color typeColor(String t) => typeColors[t] ?? Colors.grey;

// ─────────────────────────────────────────────
// DATASET
// ─────────────────────────────────────────────

const List<Pokemon> allPokemon = [
  Pokemon(id: 1, name: 'Bulbasaur', emoji: '🌱', types: ['Grass', 'Poison'],
    hp: 45, atk: 49, def: 49, spatk: 65, spdef: 65, spd: 45,
    ability: 'Overgrow', evolusi: 'Ivysaur (Lv.16)',
    weakness: ['Fire', 'Ice', 'Flying', 'Psychic'],
    role: 'Support / Tank',
    desc: 'Pokémon yang mengandalkan keseimbangan offense dan defense. Tanaman di punggungnya menyimpan energi matahari untuk memperkuat serangan.',
    partners: ['Pikachu', 'Growlithe', 'Geodude']),

  Pokemon(id: 2, name: 'Charizard', emoji: '🔥', types: ['Fire', 'Flying'],
    hp: 78, atk: 84, def: 78, spatk: 109, spdef: 85, spd: 100,
    ability: 'Blaze', evolusi: 'Final',
    weakness: ['Rock (x4)', 'Water', 'Electric'],
    role: 'Special Attacker / Sweeper',
    desc: 'Attacker cepat dengan damage tinggi, terutama di Special Attack. Sangat berbahaya tapi punya kelemahan besar terhadap Rock-type.',
    partners: ['Blastoise', 'Jolteon', 'Excadrill']),

  Pokemon(id: 3, name: 'Blastoise', emoji: '💧', types: ['Water'],
    hp: 79, atk: 83, def: 100, spatk: 85, spdef: 105, spd: 78,
    ability: 'Torrent', evolusi: 'Final',
    weakness: ['Electric', 'Grass'],
    role: 'Tank / Defensive Support',
    desc: 'Tank kuat dengan defense tinggi. Cocok untuk bertahan lama dan memberikan tekanan stabil ke lawan.',
    partners: ['Venusaur', 'Raichu', 'Dragonite']),

  Pokemon(id: 4, name: 'Pikachu', emoji: '⚡', types: ['Electric'],
    hp: 35, atk: 55, def: 40, spatk: 50, spdef: 50, spd: 90,
    ability: 'Static', evolusi: 'Raichu',
    weakness: ['Ground'],
    role: 'Fast Attacker / Utility',
    desc: 'Pokémon cepat dengan serangan listrik yang efektif melawan Water dan Flying. Tapi cukup rapuh dan perlu perlindungan.',
    partners: ['Charizard', 'Bulbasaur', 'Gyarados']),

  Pokemon(id: 5, name: 'Gengar', emoji: '👻', types: ['Ghost', 'Poison'],
    hp: 60, atk: 65, def: 60, spatk: 130, spdef: 75, spd: 110,
    ability: 'Cursed Body', evolusi: 'Final',
    weakness: ['Ghost', 'Dark', 'Psychic'],
    role: 'Special Sweeper',
    desc: 'Glass cannon dengan Special Attack tinggi dan kecepatan luar biasa. Cocok untuk menghabisi lawan dengan hit & run playstyle.',
    partners: ['Snorlax', 'Tyranitar', 'Alakazam']),

  Pokemon(id: 6, name: 'Dragonite', emoji: '🐉', types: ['Dragon', 'Flying'],
    hp: 91, atk: 134, def: 95, spatk: 100, spdef: 100, spd: 80,
    ability: 'Inner Focus', evolusi: 'Final',
    weakness: ['Ice (x4)', 'Rock', 'Dragon', 'Fairy'],
    role: 'Physical Sweeper / All-rounder',
    desc: 'Pseudo-legendary dengan stat tinggi di hampir semua aspek. Anchor tim yang sangat kuat dan versatile di battle.',
    partners: ['Heatran', 'Magnezone', 'Blastoise']),

  Pokemon(id: 7, name: 'Snorlax', emoji: '😴', types: ['Normal'],
    hp: 160, atk: 110, def: 65, spatk: 65, spdef: 110, spd: 30,
    ability: 'Thick Fat', evolusi: 'Final',
    weakness: ['Fighting'],
    role: 'Tank / Wall',
    desc: 'Tank dengan HP besar. Sulit dikalahkan dan bisa jadi tembok tim yang solid. Thick Fat mengurangi damage dari Fire dan Ice.',
    partners: ['Gengar', 'Togekiss', 'Excadrill']),

  Pokemon(id: 8, name: 'Eevee', emoji: '🧬', types: ['Normal'],
    hp: 55, atk: 55, def: 50, spatk: 45, spdef: 65, spd: 55,
    ability: 'Adaptability', evolusi: '8 Eeveelutions',
    weakness: ['Fighting'],
    role: 'Flexible / Support',
    desc: 'Unik karena punya banyak evolusi (Eeveelutions). Sangat fleksibel sesuai kebutuhan tim. Pilih evolusi sesuai gap yang perlu diisi.',
    partners: ['Jolteon', 'Vaporeon', 'Flareon']),

  Pokemon(id: 9, name: 'Vaporeon', emoji: '💧', types: ['Water'],
    hp: 130, atk: 65, def: 60, spatk: 110, spdef: 95, spd: 65,
    ability: 'Water Absorb', evolusi: 'Final (dari Eevee)',
    weakness: ['Electric', 'Grass'],
    role: 'Special Tank / Support',
    desc: 'Tank spesial dengan HP besar dan sustain tinggi. Water Absorb membuat Vaporeon kebal terhadap serangan Water dari lawan.',
    partners: ['Jolteon', 'Flareon', 'Ferrothorn']),

  Pokemon(id: 10, name: 'Jolteon', emoji: '⚡', types: ['Electric'],
    hp: 65, atk: 65, def: 60, spatk: 110, spdef: 95, spd: 130,
    ability: 'Volt Absorb', evolusi: 'Final (dari Eevee)',
    weakness: ['Ground'],
    role: 'Fast Special Sweeper',
    desc: 'Salah satu Pokémon tercepat. Cocok untuk strike sebelum lawan bergerak. Volt Absorb menyerap serangan Electric dari lawan.',
    partners: ['Vaporeon', 'Charizard', 'Scizor']),

  Pokemon(id: 11, name: 'Flareon', emoji: '🔥', types: ['Fire'],
    hp: 65, atk: 130, def: 60, spatk: 95, spdef: 110, spd: 65,
    ability: 'Flash Fire', evolusi: 'Final (dari Eevee)',
    weakness: ['Water', 'Rock', 'Ground'],
    role: 'Physical Attacker',
    desc: 'Damage fisik tinggi tapi agak lambat. Flash Fire menyerap serangan Fire dan meningkatkan power Fire-type moves.',
    partners: ['Jolteon', 'Vaporeon', 'Tyranitar']),

  Pokemon(id: 12, name: 'Lucario', emoji: '🐺', types: ['Fighting', 'Steel'],
    hp: 70, atk: 110, def: 70, spatk: 115, spdef: 70, spd: 90,
    ability: 'Steadfast', evolusi: 'Final',
    weakness: ['Fire', 'Fighting', 'Ground'],
    role: 'Mixed Sweeper',
    desc: 'Fighter dengan aura power yang bisa jadi mixed attacker. Kombinasi Fighting dan Steel memberikan coverage yang sangat luas.',
    partners: ['Gengar', 'Garchomp', 'Rotom-Wash']),

  Pokemon(id: 13, name: 'Greninja', emoji: '🥷', types: ['Water', 'Dark'],
    hp: 72, atk: 95, def: 67, spatk: 103, spdef: 71, spd: 122,
    ability: 'Protean', evolusi: 'Final',
    weakness: ['Electric', 'Grass', 'Fighting', 'Bug', 'Fairy'],
    role: 'Speed Sweeper',
    desc: 'Ninja Pokémon super cepat dengan Protean yang mengubah tipenya menjadi tipe serangan yang digunakan, memberikan STAB ekstra.',
    partners: ['Talonflame', 'Aegislash', 'Garchomp']),

  Pokemon(id: 14, name: 'Machamp', emoji: '💪', types: ['Fighting'],
    hp: 90, atk: 130, def: 80, spatk: 65, spdef: 85, spd: 55,
    ability: 'No Guard', evolusi: 'Final',
    weakness: ['Psychic', 'Flying', 'Fairy'],
    role: 'Physical Attacker',
    desc: 'Petarung kuat dengan 4 tangan. No Guard memastikan semua serangan pasti kena dan bisa melancarkan serangan beruntun dahsyat.',
    partners: ['Alakazam', 'Gengar', 'Snorlax']),

  Pokemon(id: 15, name: 'Alakazam', emoji: '🧠', types: ['Psychic'],
    hp: 55, atk: 50, def: 45, spatk: 135, spdef: 95, spd: 120,
    ability: 'Magic Guard', evolusi: 'Final',
    weakness: ['Ghost', 'Dark', 'Bug'],
    role: 'Special Sweeper',
    desc: 'Glass cannon dengan kecerdasan IQ tertinggi. Magic Guard melindungi dari damage tidak langsung seperti burn dan poison.',
    partners: ['Machamp', 'Gengar', 'Scizor']),

  Pokemon(id: 16, name: 'Gyarados', emoji: '🐲', types: ['Water', 'Flying'],
    hp: 95, atk: 125, def: 79, spatk: 60, spdef: 100, spd: 81,
    ability: 'Intimidate', evolusi: 'Final',
    weakness: ['Electric (x4)', 'Rock'],
    role: 'Physical Sweeper',
    desc: 'Monster laut yang agresif dan kuat secara fisik. Intimidate menurunkan Attack lawan saat masuk. Mega Evolution tersedia.',
    partners: ['Jolteon', 'Garchomp', 'Ferrothorn']),

  Pokemon(id: 17, name: 'Tyranitar', emoji: '🪨', types: ['Rock', 'Dark'],
    hp: 100, atk: 134, def: 110, spatk: 95, spdef: 100, spd: 61,
    ability: 'Sand Stream', evolusi: 'Final',
    weakness: ['Fighting (x4)', 'Water', 'Grass', 'Ground', 'Bug', 'Steel', 'Fairy'],
    role: 'Tank / Sweeper',
    desc: 'Pseudo-legendary kuat sebagai tank sekaligus attacker. Sand Stream otomatis memanggil sandstorm yang menguntungkan Rock-type.',
    partners: ['Excadrill', 'Garchomp', 'Rotom-Wash']),
];

// ─────────────────────────────────────────────
// APP ROOT
// ─────────────────────────────────────────────

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PokéDex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE8FF00),
          surface: Color(0xFF12121A),
        ),
        fontFamily: 'Roboto',
      ),
      home: const PokedexHome(),
    );
  }
}

// ─────────────────────────────────────────────
// HOME
// ─────────────────────────────────────────────

class PokedexHome extends StatefulWidget {
  const PokedexHome({super.key});
  @override
  State<PokedexHome> createState() => _PokedexHomeState();
}

class _PokedexHomeState extends State<PokedexHome> with TickerProviderStateMixin {
  String _search = '';
  String _filterType = 'All';
  late AnimationController _headerAnim;

  final List<String> _filterTypes = [
    'All', 'Fire', 'Water', 'Grass', 'Electric',
    'Ghost', 'Dragon', 'Psychic', 'Fighting',
    'Normal', 'Dark', 'Steel', 'Rock', 'Poison',
  ];

  List<Pokemon> get _filtered {
    return allPokemon.where((p) {
      final matchSearch = p.name.toLowerCase().contains(_search.toLowerCase());
      final matchType = _filterType == 'All' || p.types.contains(_filterType);
      return matchSearch && matchType;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _headerAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 600))..forward();
  }

  @override
  void dispose() {
    _headerAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: CustomScrollView(
        slivers: [
          // ─── HEADER ───
          SliverToBoxAdapter(child: _buildHeader()),
          // ─── FILTER CHIPS ───
          SliverToBoxAdapter(child: _buildFilterBar()),
          // ─── COUNT ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
              child: Text(
                '${filtered.length} Pokémon ditemukan',
                style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.35),
                    letterSpacing: 0.5, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          // ─── GRID ───
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            sliver: filtered.isEmpty
                ? SliverToBoxAdapter(child: _buildEmpty())
                : SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => _PokemonCard(
                        pokemon: filtered[i],
                        index: i,
                        onTap: () => _showDetail(filtered[i]),
                      ),
                      childCount: filtered.length,
                    ),
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: MediaQuery.of(context).size.width > 700 ? 360 : 400,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return FadeTransition(
      opacity: _headerAnim,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0A0A0F),
          border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.07))),
        ),
        padding: EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 16, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Poké Ball
                Container(
                  width: 36, height: 36,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                  child: ClipOval(
                    child: Column(children: [
                      Container(height: 17, color: const Color(0xFFFF3B5C)),
                      Container(height: 2, color: Colors.black),
                      Container(height: 17, color: Colors.white),
                    ]),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('PokéDex', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900,
                        color: Color(0xFFE8FF00), letterSpacing: -0.5)),
                    Text('Generation I–VI', style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.4),
                        letterSpacing: 0.5)),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A26),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white.withOpacity(0.08)),
                  ),
                  child: RichText(
                    text: TextSpan(children: [
                      TextSpan(text: '${_filtered.length}', style: const TextStyle(color: Color(0xFFE8FF00),
                          fontWeight: FontWeight.w800, fontSize: 16)),
                      TextSpan(text: '/17', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
                    ]),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Search
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A26),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.08)),
              ),
              child: TextField(
                onChanged: (v) => setState(() => _search = v),
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Cari Pokémon...',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 14),
                  prefixIcon: Icon(Icons.search_rounded, color: Colors.white.withOpacity(0.3), size: 20),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0F),
        border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.07))),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _filterTypes.length,
        itemBuilder: (ctx, i) {
          final t = _filterTypes[i];
          final isActive = _filterType == t;
          final color = t == 'All' ? const Color(0xFFE8FF00) : (typeColors[t] ?? Colors.grey);
          return GestureDetector(
            onTap: () => setState(() => _filterType = t),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: isActive ? color : color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: isActive ? color : color.withOpacity(0.25)),
              ),
              child: Text(
                t == 'All' ? 'Semua' : '${typeEmoji[t] ?? ''} $t',
                style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w700,
                  color: isActive ? (t == 'All' ? Colors.black : Colors.white) : color,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 80),
        child: Column(
          children: [
            Text('😶‍🌫️', style: TextStyle(fontSize: 56, color: Colors.white.withOpacity(0.15))),
            const SizedBox(height: 12),
            Text('Tidak ada Pokémon ditemukan', style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 14)),
          ],
        ),
      ),
    );
  }

  void _showDetail(Pokemon p) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _DetailSheet(pokemon: p),
    );
  }
}

// ─────────────────────────────────────────────
// POKEMON CARD
// ─────────────────────────────────────────────

class _PokemonCard extends StatefulWidget {
  final Pokemon pokemon;
  final int index;
  final VoidCallback onTap;
  const _PokemonCard({required this.pokemon, required this.index, required this.onTap});

  @override
  State<_PokemonCard> createState() => _PokemonCardState();
}

class _PokemonCardState extends State<_PokemonCard> with SingleTickerProviderStateMixin {
  late AnimationController _anim;
  late Animation<double> _scaleAnim;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.97).animate(
        CurvedAnimation(parent: _anim, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pokemon;
    final primaryColor = typeColor(p.types[0]);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 300 + widget.index * 50),
      curve: Curves.easeOut,
      builder: (ctx, val, child) => Opacity(
        opacity: val,
        child: Transform.translate(offset: Offset(0, 20 * (1 - val)), child: child),
      ),
      child: GestureDetector(
        onTapDown: (_) { _anim.forward(); },
        onTapUp: (_) { _anim.reverse(); widget.onTap(); },
        onTapCancel: () { _anim.reverse(); },
        child: ScaleTransition(
          scale: _scaleAnim,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF12121A),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: primaryColor.withOpacity(0.2)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [primaryColor.withOpacity(0.08), const Color(0xFF12121A)],
              ),
              boxShadow: [
                BoxShadow(color: primaryColor.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 8)),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('#${p.id.toString().padLeft(3, '0')}',
                              style: TextStyle(fontSize: 10, color: Colors.white.withOpacity(0.35),
                                  fontWeight: FontWeight.w600, letterSpacing: 1)),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 4, runSpacing: 4,
                            children: p.types.map((t) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: typeColor(t).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(color: typeColor(t).withOpacity(0.4)),
                              ),
                              child: Text('${typeEmoji[t] ?? ''} $t',
                                  style: TextStyle(fontSize: 9, color: typeColor(t),
                                      fontWeight: FontWeight.w700, letterSpacing: 0.3)),
                            )).toList(),
                          ),
                        ],
                      ),
                      Text(p.emoji, style: const TextStyle(fontSize: 40)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(p.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900,
                      letterSpacing: -0.5, color: Colors.white)),
                  Text(p.role, style: TextStyle(fontSize: 10, color: Colors.white.withOpacity(0.4),
                      fontWeight: FontWeight.w500)),
                  const SizedBox(height: 12),
                  // Stat bars
                  _StatBar(label: 'HP', val: p.hp, max: 160, color: primaryColor),
                  _StatBar(label: 'ATK', val: p.atk, max: 160, color: primaryColor),
                  _StatBar(label: 'DEF', val: p.def, max: 160, color: primaryColor),
                  _StatBar(label: 'SP.A', val: p.spatk, max: 160, color: primaryColor),
                  _StatBar(label: 'SPD', val: p.spd, max: 160, color: primaryColor),
                  const SizedBox(height: 10),
                  Divider(color: Colors.white.withOpacity(0.06), height: 1),
                  const SizedBox(height: 10),
                  Text(p.desc, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.5), height: 1.5)),
                  const SizedBox(height: 8),
                  // Weakness chips
                  if (p.weakness.isNotEmpty) ...[
                    Text('WEAKNESS', style: TextStyle(fontSize: 8, color: Colors.white.withOpacity(0.3),
                        letterSpacing: 1, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 4, runSpacing: 4,
                      children: p.weakness.take(3).map((w) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF3B5C).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: const Color(0xFFFF3B5C).withOpacity(0.25)),
                        ),
                        child: Text(w, style: const TextStyle(fontSize: 8, color: Color(0xFFFF7A93),
                            fontWeight: FontWeight.w700)),
                      )).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatBar extends StatefulWidget {
  final String label;
  final int val, max;
  final Color color;
  const _StatBar({required this.label, required this.val, required this.max, required this.color});

  @override
  State<_StatBar> createState() => _StatBarState();
}

class _StatBarState extends State<_StatBar> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    Future.delayed(const Duration(milliseconds: 100), () { if (mounted) _ctrl.forward(); });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(width: 30, child: Text(widget.label,
              style: TextStyle(fontSize: 8, color: Colors.white.withOpacity(0.35),
                  fontWeight: FontWeight.w700, letterSpacing: 0.5))),
          Expanded(
            child: AnimatedBuilder(
              animation: _anim,
              builder: (_, __) => ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (widget.val / widget.max) * _anim.value,
                  minHeight: 4,
                  backgroundColor: Colors.white.withOpacity(0.06),
                  valueColor: AlwaysStoppedAnimation(widget.color.withOpacity(0.8)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          SizedBox(width: 24, child: Text('${widget.val}',
              style: TextStyle(fontSize: 9, color: Colors.white.withOpacity(0.4),
                  fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DETAIL BOTTOM SHEET
// ─────────────────────────────────────────────

class _DetailSheet extends StatelessWidget {
  final Pokemon pokemon;
  const _DetailSheet({required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final p = pokemon;
    final primaryColor = typeColor(p.types[0]);
    final stats = [
      {'label': 'HP', 'val': p.hp},
      {'label': 'ATK', 'val': p.atk},
      {'label': 'DEF', 'val': p.def},
      {'label': 'Sp.Atk', 'val': p.spatk},
      {'label': 'Sp.Def', 'val': p.spdef},
      {'label': 'Speed', 'val': p.spd},
    ];

    return Container(
      height: MediaQuery.of(context).size.height * 0.88,
      decoration: BoxDecoration(
        color: const Color(0xFF12121A),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border.all(color: primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero
                  Row(
                    children: [
                      Text(p.emoji, style: const TextStyle(fontSize: 72)),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('#${p.id.toString().padLeft(3, '0')}',
                                style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.35),
                                    letterSpacing: 1, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 4),
                            Text(p.name, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900,
                                letterSpacing: -1, color: Colors.white)),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6, runSpacing: 6,
                              children: p.types.map((t) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: typeColor(t).withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(color: typeColor(t).withOpacity(0.4)),
                                ),
                                child: Text('${typeEmoji[t] ?? ''} $t',
                                    style: TextStyle(fontSize: 11, color: typeColor(t), fontWeight: FontWeight.w700)),
                              )).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  // Role & Ability row
                  Row(
                    children: [
                      Expanded(child: _InfoCard(label: 'ROLE', value: p.role, color: primaryColor)),
                      const SizedBox(width: 10),
                      Expanded(child: _InfoCard(label: 'ABILITY', value: p.ability, color: primaryColor)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _InfoCard(label: 'EVOLUSI', value: p.evolusi, color: primaryColor),

                  const SizedBox(height: 24),
                  _SectionTitle('Deskripsi'),
                  const SizedBox(height: 8),
                  Text(p.desc, style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.7), height: 1.65)),

                  const SizedBox(height: 24),
                  _SectionTitle('Base Stats'),
                  const SizedBox(height: 12),
                  ...stats.map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 52,
                          child: Text(s['label'] as String,
                              style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.4),
                                  fontWeight: FontWeight.w700)),
                        ),
                        SizedBox(
                          width: 36,
                          child: Text((s['val'] as int).toString(),
                              style: const TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w800)),
                        ),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: (s['val'] as int) / 160),
                              duration: const Duration(milliseconds: 800),
                              curve: Curves.easeOut,
                              builder: (_, val, __) => LinearProgressIndicator(
                                value: val,
                                minHeight: 8,
                                backgroundColor: Colors.white.withOpacity(0.06),
                                valueColor: AlwaysStoppedAnimation(primaryColor.withOpacity(0.85)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),

                  const SizedBox(height: 24),
                  _SectionTitle('Weakness'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: p.weakness.map((w) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF3B5C).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFFF3B5C).withOpacity(0.3)),
                      ),
                      child: Text(w, style: const TextStyle(fontSize: 11, color: Color(0xFFFF7A93),
                          fontWeight: FontWeight.w700)),
                    )).toList(),
                  ),

                  const SizedBox(height: 24),
                  _SectionTitle('Partner Cocok'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: p.partners.map((partner) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: primaryColor.withOpacity(0.25)),
                      ),
                      child: Text('🤝 $partner', style: TextStyle(fontSize: 12,
                          color: primaryColor, fontWeight: FontWeight.w600)),
                    )).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label, value;
  final Color color;
  const _InfoCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 9, color: color, fontWeight: FontWeight.w700, letterSpacing: 1)),
          const SizedBox(height: 3),
          Text(value, style: const TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800,
            color: Colors.white, letterSpacing: -0.3)),
        const SizedBox(width: 10),
        Expanded(child: Divider(color: Colors.white.withOpacity(0.07), height: 1)),
      ],
    );
  }
}