import 'package:flutter/material.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo con imagen
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuDJ7WNdpwHaVt7LRV8S1ZySgHpxfUzVCgEQS0DAGxnSebALUJHR4fHQPZPN6rvUynvTlxK7LWXwVNPF0oud753KYuFOFFHi5eAsaAD1TFWZ_NRSbbEQCtWEesYuPfp6lvfrrFZmpd6bTJ6xI_jFjkL5ZQbJIpKy9DuYSci4nTYKSfzl7ld4QIDvcrCKpoR-jL-QErcRF9JAQnFctFyJpPEbabkfDzYhYwMXtQT2HiyXJSpqHKr2Vi4wwPEFqGa_X5whr8A0vW-tt9b6'
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Capa oscura
          Container(color: Colors.black.withOpacity(0.6)),

          // Contenido
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),

                  // Logo
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.restaurant,
                      color: Colors.white,
                      size: 50,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Textos
                  const Text(
                    'Tu Cocina,',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    'Tu Pasión',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFf20d0d),
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'La comunidad gastronómica más grande de Bolivia te espera.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),

                  // Botón EMPEZAR
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      height: 64,
                      decoration: BoxDecoration(
                        color: const Color(0xFFf20d0d),
                        borderRadius: BorderRadius.circular(40),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFf20d0d).withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'EMPEZAR',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_downward, color: Colors.white),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Iniciar Sesión
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Iniciar Sesión',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Hecho en Bolivia
                  const Text(
                    'HECHO EN BOLIVIA',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white60,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}