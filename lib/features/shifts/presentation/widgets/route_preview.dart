import 'package:flutter/material.dart';
/// A decorative map-style route diagram, not geographical data or navigation.
class RoutePreview extends StatelessWidget {
  const RoutePreview({super.key});
  @override Widget build(BuildContext context)=>ClipRRect(borderRadius:BorderRadius.circular(18),
    child:SizedBox(height:210,width:double.infinity,child:CustomPaint(painter:_RoutePainter(Theme.of(context).colorScheme))));
}
class _RoutePainter extends CustomPainter{
  _RoutePainter(this.c);final ColorScheme c;
  @override void paint(Canvas canvas,Size size){
    final p=Paint()..color=c.primaryContainer;canvas.drawRect(Offset.zero&size,p);
    p.color=c.surface.withValues(alpha:.8);p.strokeWidth=7;p.style=PaintingStyle.stroke;
    for(var i=-3;i<9;i++){final x=i*size.width/6;canvas.drawLine(Offset(x,0),Offset(x+size.width*.62,size.height),p);}
    for(var i=0;i<5;i++){final y=i*size.height/4;canvas.drawLine(Offset(0,y),Offset(size.width,y-size.height*.20),p);}
    final river=Path()..moveTo(size.width*.83,0)..lineTo(size.width,0)..lineTo(size.width,size.height)..lineTo(size.width*.6,size.height)..quadraticBezierTo(size.width*.9,size.height*.75,size.width*.83,0);
    p.style=PaintingStyle.fill;p.color=c.primary.withValues(alpha:.16);canvas.drawPath(river,p);
    final a=Offset(size.width*.18,size.height*.73),b=Offset(size.width*.71,size.height*.24);
    final route=Path()..moveTo(a.dx,a.dy)..lineTo(size.width*.37,a.dy)..lineTo(size.width*.37,size.height*.39)..lineTo(size.width*.57,size.height*.39)..lineTo(size.width*.57,b.dy)..lineTo(b.dx,b.dy);
    p.style=PaintingStyle.stroke;p.strokeJoin=StrokeJoin.round;p.strokeCap=StrokeCap.round;p.strokeWidth=9;p.color=c.surface;canvas.drawPath(route,p);
    p.strokeWidth=5;p.color=c.primary;canvas.drawPath(route,p);
    p.style=PaintingStyle.fill;p.color=c.primary;canvas.drawCircle(a,10,p);canvas.drawCircle(b,10,p);p.color=c.onPrimary;canvas.drawCircle(a,4,p);canvas.drawCircle(b,4,p);
  }
  @override bool shouldRepaint(covariant _RoutePainter oldDelegate)=>oldDelegate.c!=c;
}
