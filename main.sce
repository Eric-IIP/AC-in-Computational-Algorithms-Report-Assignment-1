exec('1-1.sce');
exec('1-2.sce');
exec('1-3.sce');

nrows = 3
ncols = 3
density = 0.5


// problem 1-1
A = sprand(nrows, ncols, density)
[A, val, col_ind, row_ptr] = sparse_to_crs(A)

//problem 1-2
// reuse the A
x = rand(ncols, 1)
y1 = A*x
y2 = crs_mat_vec(val, col_ind, row_ptr, x, nrows)
norm(y1-y2)

//problem1-3
// reuse the A since it's square matrix already
// has to make it symmetric
A = A.' + A

z1 = A * x
z2 = symmetric_matvec_mult(A, x, nrows)
norm(z1-z2)


// problem 2-1 from Oct 3 class
exec('2-1.sce');
exec('2-2.sce');
