import { Aluno } from './models/aluno';

var aluno1 = new Aluno('fulano', 12345);
var aluno2 = new Aluno('ciclano', 67890);

aluno1.mover('cima');
aluno2.mover('baixo');