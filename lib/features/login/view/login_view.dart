import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/login/viewModel/login_viewmodel.dart';
import 'package:provider/provider.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<LoginModel>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Digite seu nome',
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
              ),
              onChanged: vm.updateInputName,
            ),
            const SizedBox(height: 20),

            ElevatedButton(onPressed: vm.saveName, child: const Text('Salvar')),
            const SizedBox(height: 20),

            TextField(
              decoration: InputDecoration(
                labelText: 'Digite seu nome',
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
              ),
              controller: TextEditingController(text: vm.savedName),
              readOnly: true,
            ),
          ],
        ),
      ),
    );
  }
}
