"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const aluno_1 = require("./models/aluno");
var aluno1 = new aluno_1.Aluno('fulano', 12345);
var aluno2 = new aluno_1.Aluno('ciclano', 67890);
aluno1.mover('cima');
aluno2.mover('baixo');
