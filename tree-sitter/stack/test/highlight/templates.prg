var query = t`${command.format("SampleTable")} where "FieldOne" = :1 ${condition}`;
//          ^ keyword
//            ^ punctuation.special
//              ^ variable
//                      ^ function.method
//                              ^ string
//                                           ^ punctuation.special
//                                             ^ string
//                                                                     ^ variable

var text = T"hello ${user.name} end";
//           ^ string
//                   ^ variable
//                        ^ property
//                              ^ string

var nested = т`${build(@{key: t"${value}"})}`;
//               ^ function
//                                ^ variable

var plain = "${value}";
//             ^ string

var following = true;
//  ^ variable
//              ^ keyword

