import 'dart:io';
void main(){
  int cost = 0;
  print('======= Welcome to the Parking area ======= \nEnter the time which you parking here :');
  int time = int.tryParse(stdin.readLineSync()??'0') ?? 0;
  print('Enter \"y\" is this day weekend OR \"N\" if this day is\'nt Weekend');
  String isWeekend = stdin.readLineSync()??'0';

if (time == 1 || time == 2){
  print("No Cost this time is free!!");
}
else if(time >= 3 && time <= 6){
  time -= 2;
  cost = time * 10;
 // print("The Cost is $cost\$ ");
}
else{
  cost = 30 + (time - 5) * 20;
}
if(isWeekend == 'y' && time > 2){
  print('The cost is ${cost + 50} \$');
}
else if(isWeekend != 'y'){
  print('The cost is $cost \$');
}
 
}



