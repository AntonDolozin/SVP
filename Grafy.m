function [] = Grafy(a, b, c, a0, q, m1, m2)
%GRAFY Summary of this function goes here
%   Detailed explanation goes here
syms k;
funcForSequences = @(a1, q1, n) (a1 *(1 - q1^(n+1))/(1-q1));
sum10Terms = funcForSequences(a0, q, 10);
sum50Terms = funcForSequences(a0, q,50);
sum100Terms = funcForSequences(a0, q,100);
sum1000Terms = funcForSequences(a0, q,1000);
sum10000Terms = funcForSequences(a0, q,10000);
sum100000Terms = funcForSequences(a0, q,100000);
sum1000000Terms =funcForSequences(a0, q,1000000);
fileToWriteSequence =fopen("DataOutput/VystupPostupnosti.txt", "w+");
fprintf(fileToWriteSequence, "\nSucet prvych 10 clenov: %s\n", string(vpa(sum10Terms,4)));
fprintf(fileToWriteSequence, "\nSucet prvych 50 clenov: %s\n", string(vpa(sum50Terms,4)));
fprintf(fileToWriteSequence, "\nSucet prvych 100 clenov: %s\n", string(vpa(sum100Terms,4)));
fprintf(fileToWriteSequence, "\nSucet prvych 1000 clenov: %s\n", string(vpa(sum1000Terms,4)));
fprintf(fileToWriteSequence, "\nSucet prvych 10000 clenov: %s\n", string(vpa(sum10000Terms,4)));
fprintf(fileToWriteSequence, "\nSucet prvych 100000 clenov: %s\n", string(vpa(sum100000Terms,4)));
fprintf(fileToWriteSequence, "\nSucet prvych 1000000 clenov: %s\n", string(vpa(sum1000000Terms,4)));
fclose(fileToWriteSequence);





end