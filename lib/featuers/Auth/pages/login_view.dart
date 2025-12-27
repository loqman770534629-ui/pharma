// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class LoginView extends StatefulWidget {
//   const LoginView({super.key});

//   @override
//   State<LoginView> createState() => _LoginViewState();
// }

// class _LoginViewState extends State<LoginView> {
//   final supabase = Supabase.instance.client;
//   final _formKey = GlobalKey<FormState>();
//   final email = TextEditingController();
//   final password = TextEditingController();
//   bool _obscure = true;
//   bool _loading = false;

//   @override
//   void dispose() {
//     email.dispose();
//     password.dispose();
//     super.dispose();
//   }

//   String? _emailValidator(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Please enter email';
//     final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
//     if (!emailRegex.hasMatch(v.trim())) return 'Enter a valid email';
//     return null;
//   }

//   String? _passwordValidator(String? v) {
//     if (v == null || v.isEmpty) return 'Please enter password';
//     if (v.length < 6) return 'Password must be at least 6 characters';
//     return null;
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//     setState(() => _loading = true);
//     await Future.delayed(const Duration(seconds: 1));
//     setState(() => _loading = false);
//     if (!mounted) return;
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(const SnackBar(content: Text('Logged in (demo)')));
//   }

//   SignUp() async {
//     final response = await supabase.auth.signUp(
//       email: email.text,
//       password: password.text,
//     );
//     if (response.error == null) {
//       AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadiusGeometry.circular(16),
//         ),
//         title: Text('the login is succesfuly '),
//       );
//     } else {
//       print('خطأ ${response.error!.message}');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text(
//           'Pharma Login',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//         ),
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: 480),
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(
//                       'Welcome to pharma',
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     const Text(
//                       'Sign in to continue',
//                       style: TextStyle(color: Colors.black54),
//                     ),
//                     const SizedBox(height: 20),
//                     TextFormField(
//                       controller: email,
//                       keyboardType: TextInputType.emailAddress,
//                       decoration: const InputDecoration(
//                         labelText: 'Email',
//                         prefixIcon: Icon(Icons.email),
//                         border: OutlineInputBorder(),
//                       ),
//                       validator: _emailValidator,
//                     ),
//                     const SizedBox(height: 12),
//                     TextFormField(
//                       controller: password,
//                       obscureText: _obscure,
//                       decoration: InputDecoration(
//                         labelText: 'Password',
//                         prefixIcon: const Icon(Icons.lock),
//                         border: const OutlineInputBorder(),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             _obscure ? Icons.visibility_off : Icons.visibility,
//                           ),
//                           onPressed: () => setState(() => _obscure = !_obscure),
//                         ),
//                       ),
//                       validator: _passwordValidator,
//                     ),
//                     const SizedBox(height: 12),
//                     SizedBox(
//                       width: double.infinity,
//                       child: FilledButton(
//                         onPressed: () {
//                           SignUp();
//                         },
//                         child: _loading
//                             ? const SizedBox(
//                                 height: 18,
//                                 width: 18,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2,
//                                   color: Color(0xFF0066FF),
//                                 ),
//                               )
//                             : const Text('Login'),
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text("Don't have an account?"),
//                         TextButton(
//                           onPressed: () =>
//                               Navigator.of(context).pushNamed('/register'),
//                           child: const Text('Register'),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// extension on AuthResponse {
//   get error => null;
// }

// import 'package:flutter/material.dart';
// import 'package:pharma/featuers/Auth/pages/register_view.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class LoginView extends StatefulWidget {
//   const LoginView({super.key});

//   @override
//   State<LoginView> createState() => _LoginViewState();
// }

// class _LoginViewState extends State<LoginView> {
//   final supabase = Supabase.instance.client;
//   final _formKey = GlobalKey<FormState>();
//   final email = TextEditingController();
//   final password = TextEditingController();
//   bool _obscure = true;
//   bool _loading = false;

//   @override
//   void dispose() {
//     email.dispose();
//     password.dispose();
//     super.dispose();
//   }

//   String? _emailValidator(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Please enter email';
//     final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
//     if (!emailRegex.hasMatch(v.trim())) return 'Enter a valid email';
//     return null;
//   }

//   String? _passwordValidator(String? v) {
//     if (v == null || v.isEmpty) return 'Please enter password';
//     if (v.length < 6) return 'Password must be at least 6 characters';
//     return null;
//   }

//   Future<void> _signIn() async {
//     // التحقق من أن الحقول ليست فارغة وصحيحة
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }
//     // تفعيل علامة التحميل
//     setState(() => _loading = true);

//     try {
//       // محاولة تسجيل الدخول باستخدام Supabase
//       await supabase.auth.signInWithPassword(
//         email: email.text.trim(),
//         password: password.text.trim(),
//       );

//       // إذا نجح تسجيل الدخول (ولم يتم الخروج من الصفحة)
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(const SnackBar(content: Text('Login Successful!')));
//         // هنا يمكنك الانتقال إلى الصفحة الرئيسية
//         // مثال: Navigator.of(context).pushReplacementNamed('/home');
//       }
//     } on AuthException catch (e) {
//       // معالجة أخطاء المصادقة (مثل كلمة مرور خاطئة أو مستخدم غير موجود)
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(e.message),
//             backgroundColor: Theme.of(context).colorScheme.error,
//           ),
//         );
//       }
//     } catch (e) {
//       // معالجة أي أخطاء عامة أخرى
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('An unexpected error occurred: $e'),
//             backgroundColor: Theme.of(context).colorScheme.error,
//           ),
//         );
//       }
//     } finally {
//       // إيقاف علامة التحميل (سواء نجح أو فشل)
//       if (mounted) {
//         setState(() => _loading = false);
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text(
//           'Pharma Login',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//         ),
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: 480),
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(
//                       'Welcome to pharma',
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     const Text(
//                       'Sign in to continue',
//                       style: TextStyle(color: Colors.black54),
//                     ),
//                     const SizedBox(height: 20),
//                     TextFormField(
//                       controller: email,
//                       keyboardType: TextInputType.emailAddress,
//                       decoration: const InputDecoration(
//                         labelText: 'Email',
//                         prefixIcon: Icon(Icons.email),
//                         border: OutlineInputBorder(),
//                       ),
//                       validator: _emailValidator,
//                     ),
//                     const SizedBox(height: 12),
//                     TextFormField(
//                       controller: password,
//                       obscureText: _obscure,
//                       decoration: InputDecoration(
//                         labelText: 'Password',
//                         prefixIcon: const Icon(Icons.lock),
//                         border: const OutlineInputBorder(),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             _obscure ? Icons.visibility_off : Icons.visibility,
//                           ),
//                           onPressed: () => setState(() => _obscure = !_obscure),
//                         ),
//                       ),
//                       validator: _passwordValidator,
//                     ),
//                     const SizedBox(height: 12),
//                     SizedBox(
//                       width: double.infinity,
//                       child: FilledButton(
//                         // يتم تعطيل الزر (null) إذا كانت _loading = true
//                         onPressed: _loading ? null : _signIn,
//                         child: _loading
//                             ? const SizedBox(
//                                 height: 18,
//                                 width: 18,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2,
//                                   color: Colors.white, // لون يناسب الزر
//                                 ),
//                               )
//                             : const Text('Login'),
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text("Don't have an account?"),
//                         TextButton(
//                           onPressed: () {
//                             Navigator.of(context).push(
//                               MaterialPageRoute(
//                                 builder: (context) => const RegisterView(),
//                               ),
//                             );
//                           },
//                           child: const Text('Register'),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class LoginPage extends StatefulWidget {
//   @override
//   _LoginPageState createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   // مفتاح للـ Form لاستخدامه في التحقق
//   final _formKey = GlobalKey<FormState>();

//   final email = TextEditingController();
//   final password = TextEditingController();
//   // وحدات تحكم (Controllers) للحصول على النص من الحقول
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();

//   bool _obscurePassword = true; // لإخفاء/إظهار كلمة المرور

//   @override
//   void dispose() {
//     // تنظيف الـ controllers عند إغلاق الصفحة
//     _usernameController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   void _login() {
//     // التحقق من أن الحقول صالحة (غير فارغة)
//     if (_formKey.currentState!.validate()) {
//       // إذا كانت البيانات صحيحة، احصل على القيم
//       String username = _usernameController.text;
//       String password = _passwordController.text;

//       // TODO: هنا تضع الكود الفعلي لتسجيل الدخول
//       // (مثل إرسال البيانات إلى API أو التحقق منها)

//       print('Username: $username');
//       print('Password: $password');

//       // إظهار رسالة نجاح (كمثال)
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('جاري تسجيل الدخول...')));
//     }
//   }

//   signUp() async {
//     final AuthResponse response = await Supabase.instance.client.auth signUp(
//       email: email.text,
//       password: password.text,
//     );

//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('تسجيل الدخول')),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Form(
//           key: _formKey, // ربط المفتاح بالـ Form
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center, // توسيط المحتوى
//             children: [
//               // --- حقل اسم المستخدم ---
//               TextFormField(
//                 controller: _usernameController,
//                 decoration: InputDecoration(
//                   labelText: 'اسم المستخدم',
//                   prefixIcon: Icon(Icons.person_outline),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12.0),
//                   ),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'الرجاء إدخال اسم المستخدم';
//                   }
//                   return null;
//                 },
//               ),

//               SizedBox(height: 20), // فاصل
//               // --- حقل كلمة المرور ---
//               TextFormField(
//                 controller: _passwordController,
//                 obscureText: _obscurePassword, // لإخفاء كلمة المرور
//                 decoration: InputDecoration(
//                   labelText: 'كلمة المرور',
//                   prefixIcon: Icon(Icons.lock_outline),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12.0),
//                   ),
//                   // إضافة أيقونة لإظهار/إخفاء كلمة المرور
//                   suffixIcon: IconButton(
//                     icon: Icon(
//                       _obscurePassword
//                           ? Icons.visibility_off
//                           : Icons.visibility,
//                     ),
//                     onPressed: () {
//                       setState(() {
//                         _obscurePassword = !_obscurePassword;
//                       });
//                     },
//                   ),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'الرجاء إدخال كلمة المرور';
//                   }
//                   return null;
//                 },
//               ),

//               SizedBox(height: 30), // فاصل
//               // --- زر تسجيل الدخول ---
//               ElevatedButton(
//                 onPressed: _login, // استدعاء دالة تسجيل الدخول عند الضغط
//                 style: ElevatedButton.styleFrom(
//                   minimumSize: Size(double.infinity, 50), // عرض كامل
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12.0),
//                   ),
//                 ),
//                 child: Text('تسجيل الدخول', style: TextStyle(fontSize: 18)),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // مفتاح للـ Form لاستخدامه في التحقق
  final _formKey = GlobalKey<FormState>();

  // --- (تم التعديل) ---
  // وحدات تحكم موحدة
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true; // لإخفاء/إظهار كلمة المرور
  bool _isLoading = false; // لإظهار مؤشر التحميل

  @override
  void dispose() {
    // تنظيف الـ controllers عند إغلاق الصفحة
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// --- (جديد) ---
  /// دالة تسجيل الدخول باستخدام Supabase
  Future<void> _signIn() async {
    // التحقق من أن الحقول صالحة (غير فارغة)
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // استخدام Supabase لتسجيل الدخول
      await Supabase.instance.client.auth.signInWithPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // إذا نجح تسجيل الدخول، يمكنك الانتقال لصفحة أخرى
      // if (mounted) Navigator.of(context).pushReplacementNamed('/home');
    } on AuthException catch (e) {
      // إظهار رسالة خطأ
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطأ في تسجيل الدخول: ${e.message}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // معالجة أي أخطاء أخرى غير متوقعة
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('حدث خطأ غير متوقع: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    setState(() {
      _isLoading = false;
    });
  }

  /// --- (تم التعديل) ---
  /// دالة إنشاء حساب جديد باستخدام Supabase
  Future<void> _signUp() async {
    // التحقق من أن الحقول صالحة
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // (تم إصلاح الخطأ هنا)
      // استخدام Supabase لإنشاء حساب
      await Supabase.instance.client.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // إظهار رسالة نجاح (Supabase يتطلب تأكيد البريد الإلكتروني)
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'تم إنشاء الحساب! يرجى مراجعة بريدك الإلكتروني للتفعيل.',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } on AuthException catch (e) {
      // إظهار رسالة خطأ
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطأ في إنشاء الحساب: ${e.message}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // معالجة أي أخطاء أخرى
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('حدث خطأ غير متوقع: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تسجيل الدخول أو إنشاء حساب')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey, // ربط المفتاح بالـ Form
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // توسيط المحتوى
            children: [
              // --- (تم التعديل) حقل البريد الإلكتروني ---
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'البريد الإلكتروني', // (تم التغيير)
                  prefixIcon: Icon(Icons.email_outlined), // (تم التغيير)
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                keyboardType: TextInputType.emailAddress, // (جديد)
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال البريد الإلكتروني'; // (تم التغيير)
                  }
                  if (!value.contains('@')) {
                    return 'الرجاء إدخال بريد إلكتروني صحيح';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20), // فاصل
              // --- حقل كلمة المرور ---
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword, // لإخفاء كلمة المرور
                decoration: InputDecoration(
                  labelText: 'كلمة المرور',
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال كلمة المرور';
                  }
                  if (value.length < 6) {
                    return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                  }
                  return null;
                },
              ),

              SizedBox(height: 30), // فاصل
              // --- (جديد) إظهار مؤشر التحميل أو الأزرار ---
              _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : Column(
                      children: [
                        // --- زر تسجيل الدخول ---
                        ElevatedButton(
                          onPressed: _signIn, // (تم التغيير)
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                          child: Text(
                            'تسجيل الدخول',
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),

                        SizedBox(height: 12), // فاصل
                        // --- (جديد) زر إنشاء حساب ---
                        TextButton(
                          onPressed: _signUp,
                          child: Text('ليس لديك حساب؟ إنشاء حساب جديد'),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
