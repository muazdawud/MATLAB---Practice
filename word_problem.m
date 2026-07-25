%   Problem:
%   Liz buys three apples, a dozen bananas, and one cantaloupe for $2.36. Bob buys a dozen
%   apples and two cantaloupe for $5.26. Carol buys two bananas and three cantaloupe
%   for $2.77. How much do single pieces of each fruit cost?
%
%   From the above information, we could deduce three simultaneous polynomial functions;
%     (Making the prices in hundredths)
%     - 3x + 12y + z = 236
%     - 12x + 2z = 526
%     - 2y + 3z = 277
%
%   x = Apple
%   y = Banana
%   z = Cantaloupe

A = [3 12 1; 12 0 2; 0 2 3];

B = [236;526;277];

ans = A\B;

display(ans./100);
