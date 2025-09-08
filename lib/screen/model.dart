


import 'package:flutter/material.dart';

class Model
{
  String? image;
  String ? text;

  Model(this.image,this.text);
}


List lis = datalist.map((e)=>Model(e["image"], e["text"])).toList();

var datalist = [
  {"image":"assets/img/nat.jpg","text":"hello"},
  {"image":"assets/img/dog.jpg","text":"hii"},
  {"image":"assets/img/vk.jpg","text":"sky"},
  {"image":"assets/img/sk.jpg","text":"Rainbow"},
  {"image":"assets/img/sv.jpg","text":"dog"},
];


List a = [
  "assets/img/nat.jpg",
  "assets/img/sv.jpg",
  "assets/img/vk.jpg",
  "assets/img/sj.jpg",
  "assets/img/dog.jpg",


];

class data
{

  String? image;
  String ? text;

  data(this.image,this.text);
}


List list = datalist.map((e)=>Model(e["Icons"], e["text"])).toList();


var photo = [
  {"image":"assets/img/nat.jpg"},
  {"image":"assets/img/dog.jpg"},
  {"image":"assets/img/vk.jpg"},
  {"image":"assets/img/sk.jpg"},
  {"image":"assets/img/sv.jpg"},
];


List c = [
  "assets/img/nat.jpg",
  "assets/img/sv.jpg",
  "assets/img/vk.jpg",
  "assets/img/sj.jpg",
  "assets/img/dog.jpg",




];



