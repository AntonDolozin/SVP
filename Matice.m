function [] = Matice()
%MATICE Summary of this function goes here
%   Detailed explanation goes here
if isfolder("DataInput") == false
    msgbox("Precinok pre zapis vstupnej matice ne existuje.");
    return
end
if isfolder("DataOutput") == false
    msgbox("Precinok pre zapis vystupu ne existuje. ")
    return
end
lower_bound_for_matrix_size = 3;
upper_bound_for_matrix_size = 7;
if floor(lower_bound_for_matrix_size) ~= lower_bound_for_matrix_size || floor(upper_bound_for_matrix_size) ~= upper_bound_for_matrix_size
    msgbox("Rozmery musia byt' cele cisla");
    return
end
if lower_bound_for_matrix_size > upper_bound_for_matrix_size || lower_bound_for_matrix_size < 3 || upper_bound_for_matrix_size < 3
    msgbox("Rozmiery matice neboli zadane spravne.");
    return
end
lower_bound_for_interval = -150;
upper_bound_for_interval = 150;
if lower_bound_for_interval > upper_bound_for_interval
    msgbox("Interval hodnot musi byt' zadany spravne.");
    return
end
if floor(lower_bound_for_interval) ~=lower_bound_for_interval || floor(upper_bound_for_interval) ~= upper_bound_for_interval
    msgbox("Hranice intervalu musia byt' cele ");
    return
end
if lower_bound_for_interval ~= -150 || upper_bound_for_interval ~= 150
    msgbox("Hranici musia byt' presne -150 a 150.");
    return
end
m = randi([lower_bound_for_matrix_size, upper_bound_for_matrix_size], 1);
n = randi([lower_bound_for_matrix_size, upper_bound_for_matrix_size], 1);
b = (upper_bound_for_interval -(lower_bound_for_interval)).*rand(1,1) +lower_bound_for_interval;
a = (b-(lower_bound_for_interval)).*rand(1,1) +lower_bound_for_interval;
A = eye(m, n);
A = (a + (b-a)) *rand(m, n);
A = round(A);
maxA = max(max(A));
minA = min(min(A));
B = A * A';
fileToWriteInput = fopen("DataInput/Matice.txt", "w+");
fprintf(fileToWriteInput, "Hodnota cisla a: %.4f\n", a);
fprintf(fileToWriteInput, "Hodnota cisla b: %.4f\n", b);
fprintf(fileToWriteInput, "Interval hodnot: <%d, %d>\n", [minA,maxA]);
fprintf(fileToWriteInput, "\nMatica A: \n");
helperTableForWritingA = table(A);
for i = 1: size(A,1)
  fprintf(fileToWriteInput, "%d\t", A(i,:));
   fprintf(fileToWriteInput, "\n");
end
%writetable(helperTableForWritingA, 'DataInput/Matice.txt', 'WriteMode','append', 'Delimiter', 'tab');
fprintf(fileToWriteInput, "\nMatica B: \n");
%writematrix(B, "DataInput/Matice.txt", 'WriteMode','append', 'Delimiter', 'tab');
helperTableForWriting = table(B);
writetable(helperTableForWriting,"DataInput/Matice.txt","WriteMode","append","Delimiter", 'tab');
matReader = matfile("matrix_data.mat", "Writable",true);
C = fscanf(fileToWriteInput, "%d\t", [size(B, 1),size(B,2)])


fclose(fileToWriteInput);
if size(C) ~= size(B)
    msgbox("Nacitana matica nie je spravna.");
   return
end
r = rank(C);
fileToWrite = fopen("DataOutput/MaticeVysledky.txt", "w+");
fprintf(fileToWrite, "Hodnost matice B: %d\n", r);
if size(C,1) ~= size(C,2)
    fclose(fileToWrite);
    msgbox("Matica nie je stvorcova, determinant ne existuje.");
    return
end
determinant = det(C);
fprintf(fileToWrite, "Determinant matice B: %.4f\n", determinant);
if determinant == 0
    msgbox("Matica B je singularna, cize ne ma inverznu.");
    return
end
inverseB = inv(C);
fprintf(fileToWrite, "\nInverzna matica B^-1: \n");
for i = 1: m
    fprintf(fileToWrite, "%.4f\t", inverseB(i,:));
    fprintf(fileToWrite, '\n');
end
fclose(fileToWrite);








end