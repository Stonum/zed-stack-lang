var query = "SeLeCt selection, :1::integer, @value, 42 FrOm StAcK.[Table Name]";
//           ^ keyword
//                  ^ !keyword
//                             ^ variable.parameter
//                               ^ !variable.parameter
//                                 ^ keyword
//                                          ^ variable.parameter
//                                                  ^ number
//                                                     ^ keyword
//                                                          ^ keyword

var multiline = `SELECT ``quoted``
FROM ~Таблица~ JOIN #временная ON Код = :код`;
//   ^ keyword
//                  ^ keyword
//                                      ^ variable.parameter

var plain = 'SELECT :1 FROM ~Table~';
//           ^ !keyword
//                  ^ !variable.parameter

var comment = "SELECT 1 -- FROM :ignored";
//                      ^ comment
//                         ^ !keyword
//                              ^ !variable.parameter

var path = "path // fragment"; var following = 1;
//                  ^ !comment
//                                 ^ variable

var escapes = "SELECT \"field\" FROM stack.Таблица";
//                              ^ keyword
//                                   ^ keyword
