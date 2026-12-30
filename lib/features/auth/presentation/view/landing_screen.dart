import 'package:flutter/material.dart';
import '../../../../shared/widgets/atoms/app_button.dart';
import '../../../../shared/widgets/molecules/brand_lockup.dart';
import '../../../../shared/widgets/organisms/app_page_scaffold.dart';
import '../widgets/terms_notice.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key, required this.onRegister, required this.onLogin,this.onPreview,this.busy=false,this.error});
  final VoidCallback onRegister, onLogin;
  final VoidCallback? onPreview;final bool busy;final String? error;
  @override
  Widget build(BuildContext context) => AppPageScaffold(
    body: Column(children: [
      const SizedBox(height: 35), const BrandLockup(), const SizedBox(height: 52),
      Container(width: 158, height: 158, decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(44)),
        child: Icon(Icons.travel_explore_rounded, size: 86, color: Theme.of(context).colorScheme.primary)),
      const SizedBox(height: 32),
      Text('Find your next\nopportunity', textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 13),
      Text('Discover jobs from companies near you. Build your profile and take the next step in your career.',
        textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
    ]),
    footer: Column(crossAxisAlignment:CrossAxisAlignment.stretch,children: [
      if(error!=null) Padding(padding:const EdgeInsets.only(bottom:10),child:Text(error!,style:TextStyle(color:Theme.of(context).colorScheme.error))),
      AppButton(label: busy?'Please wait…':'Get started', onPressed: busy?null:(onPreview??onRegister)),
      if(onPreview!=null) Text('Explore the demo workspace without creating an account.',textAlign:TextAlign.center,style:Theme.of(context).textTheme.bodySmall),
      if(onPreview!=null) TextButton(onPressed:busy?null:onRegister,child:const Text('Create account')),
      const SizedBox(height: 12),
      OutlinedButton(onPressed: busy?null:onLogin, child: Text('Sign in')),
      const SizedBox(height: 10),
      const TermsNotice(),
    ]));
}
