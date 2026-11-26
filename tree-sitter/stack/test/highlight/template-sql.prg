var query = t"SELECT 42 FROM ~Таблица~ WHERE Код = :1 AND Тип = @kind ${condition}";
//            ^ keyword
//                   ^ number
//                      ^ keyword
//                           ^ keyword
//                                     ^ keyword
//                                                 ^ variable.parameter
//                                                              ^ variable.parameter

var query = t`SELECT 42 FROM ~Таблица~ WHERE Код = :1 AND Тип = @kind ${condition}`;
//            ^ keyword
//                   ^ number
//                      ^ keyword
//                           ^ keyword
//                                     ^ keyword
//                                                 ^ variable.parameter
//                                                              ^ variable.parameter

var query = T"SELECT 42 FROM ~Таблица~ WHERE Код = :1 AND Тип = @kind ${condition}";
//            ^ keyword
//                   ^ number
//                      ^ keyword
//                           ^ keyword
//                                     ^ keyword
//                                                 ^ variable.parameter
//                                                              ^ variable.parameter

var query = T`SELECT 42 FROM ~Таблица~ WHERE Код = :1 AND Тип = @kind ${condition}`;
//            ^ keyword
//                   ^ number
//                      ^ keyword
//                           ^ keyword
//                                     ^ keyword
//                                                 ^ variable.parameter
//                                                              ^ variable.parameter

var query = т"SELECT 42 FROM ~Таблица~ WHERE Код = :1 AND Тип = @kind ${condition}";
//            ^ keyword
//                   ^ number
//                      ^ keyword
//                           ^ keyword
//                                     ^ keyword
//                                                 ^ variable.parameter
//                                                              ^ variable.parameter

var query = т`SELECT 42 FROM ~Таблица~ WHERE Код = :1 AND Тип = @kind ${condition}`;
//            ^ keyword
//                   ^ number
//                      ^ keyword
//                           ^ keyword
//                                     ^ keyword
//                                                 ^ variable.parameter
//                                                              ^ variable.parameter

var query = Т"SELECT 42 FROM ~Таблица~ WHERE Код = :1 AND Тип = @kind ${condition}";
//            ^ keyword
//                   ^ number
//                      ^ keyword
//                           ^ keyword
//                                     ^ keyword
//                                                 ^ variable.parameter
//                                                              ^ variable.parameter

var query = Т`SELECT 42 FROM ~Таблица~ WHERE Код = :1 AND Тип = @kind ${condition}`;
//            ^ keyword
//                   ^ number
//                      ^ keyword
//                           ^ keyword
//                                     ^ keyword
//                                                 ^ variable.parameter
//                                                              ^ variable.parameter

var dynamic = t"${command.format(name)} SELECT * FROM ~${table}~ WHERE Код = :id";
//                ^ variable
//                                      ^ keyword
//                                                       ^ variable
//                                                               ^ keyword
//                                                                           ^ variable.parameter

var comment = t"SELECT 1 -- ${note} FROM :ignored";
//              ^ keyword
//                            ^ variable
//                                  ^ comment
//                                       ^ comment

var nested = t"SELECT ${build(@{key: t"FROM ${value}"})} WHERE id = :1";
//             ^ keyword
//                      ^ function
//                                     ^ keyword
//                                            ^ variable
//                                                       ^ keyword

var plainText = t"hello ${user.name} end";
//                ^ string
//                        ^ variable
//                             ^ property
//                                   ^ keyword

var multiline = t`SELECT 1 -- ${note} FROM :ignored
//                ^ keyword
//                              ^ variable
//                                    ^ comment
//                                         ^ comment
FROM stack.Таблица WHERE Код = ${value}`;
//   ^ keyword
//                 ^ keyword
//                               ^ variable
