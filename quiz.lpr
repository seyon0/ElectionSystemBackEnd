program quiz;
var
  questions: array[1..10] of string;
  option1, option2, option3, option4: array[1..10] of string;
  answers: array[1..10] of char;
  i, score: integer;
  userAnswer: char;

begin
  score := 0;

  questions[1] := 'What is the capital of France?';
  option1[1] := 'A. Berlin';
  option2[1] := 'B. Madrid';
  option3[1] := 'C. Paris';
  option4[1] := 'D. Rome';
  answers[1] := 'C';

  questions[2] := 'Which planet is known as the Red Planet?';
  option1[2] := 'A. Earth';
  option2[2] := 'B. Mars';
  option3[2] := 'C. Venus';
  option4[2] := 'D. Jupiter';
  answers[2] := 'B';

  questions[3] := 'What is the largest ocean on Earth?';
  option1[3] := 'A. Atlantic';
  option2[3] := 'B. Indian';
  option3[3] := 'C. Arctic';
  option4[3] := 'D. Pacific';
  answers[3] := 'D';

  questions[4] := 'Who wrote "Romeo and Juliet"?';
  option1[4] := 'A. Charles Dickens';
  option2[4] := 'B. William Shakespeare';
  option3[4] := 'C. Mark Twain';
  option4[4] := 'D. Jane Austen';
  answers[4] := 'B';

  questions[5] := 'What is 5 * 6?';
  option1[5] := 'A. 30';
  option2[5] := 'B. 20';
  option3[5] := 'C. 15';
  option4[5] := 'D. 25';
  answers[5] := 'A';

  questions[6] := 'Which gas do plants use for photosynthesis?';
  option1[6] := 'A. Oxygen';
  option2[6] := 'B. Nitrogen';
  option3[6] := 'C. Carbon Dioxide';
  option4[6] := 'D. Hydrogen';
  answers[6] := 'C';

  questions[7] := 'Who painted the Mona Lisa?';
  option1[7] := 'A. Michelangelo';
  option2[7] := 'B. Leonardo da Vinci';
  option3[7] := 'C. Raphael';
  option4[7] := 'D. Van Gogh';
  answers[7] := 'B';

  questions[8] := 'What is the square root of 64?';
  option1[8] := 'A. 6';
  option2[8] := 'B. 7';
  option3[8] := 'C. 8';
  option4[8] := 'D. 9';
  answers[8] := 'C';

  questions[9] := 'Which continent is Egypt located in?';
  option1[9] := 'A. Asia';
  option2[9] := 'B. Europe';
  option3[9] := 'C. Africa';
  option4[9] := 'D. South America';
  answers[9] := 'C';

  questions[10] := 'Which is the smallest prime number?';
  option1[10] := 'A. 0';
  option2[10] := 'B. 1';
  option3[10] := 'C. 2';
  option4[10] := 'D. 3';
  answers[10] := 'C';

  for i := 1 to 10 do
  begin
    writeln;
    writeln('Question ', i, ': ', questions[i]);
    writeln(option1[i]);
    writeln(option2[i]);
    writeln(option3[i]);
    writeln(option4[i]);
    write('Your answer (A/B/C/D): ');
    readln(userAnswer);
    userAnswer := UpCase(userAnswer);

    if userAnswer = answers[i] then
    begin
      writeln('Correct!');
      score := score + 1;
    end
    else
      writeln('Wrong! Correct answer is ', answers[i]);
  end;

  writeln;
  writeln('Quiz Completed!');
  writeln('Your Final Score: ', score, ' / 10');

  readln;
end.

