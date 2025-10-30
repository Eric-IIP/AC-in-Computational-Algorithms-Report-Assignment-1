// generate the sparse matrix based on given nrows, ncols, density parameters
// and return the sparse matrix in CRS format
// parameters to return: A (the sparse matrix); val (non zero elements of A);
// col_ind (column number of nonzero elements of A); row_ptr (location of first 
// nonzero element in each row.) 

function [A, val, col_ind, row_ptr] = sparse_to_crs(A)
    // getting the size of the matrix
    [nrows, ncols] = size(A);
    // CRS format arrays
    val = [];
    col_ind = [];
    row_ptr = zeros(1, nrows + 1);
    
    nnz_count = 0;
    
    // loop
    for i = 1:nrows
        row_ptr(i) = nnz_count + 1;  // first element always 1, from new row nnz+1
        
        // nnzs in the same row
        for j = 1:ncols
            if A(i, j) ~= 0 then
                nnz_count = nnz_count + 1;
                val(nnz_count) = A(i, j);
                col_ind(nnz_count) = j;
            end
        end
    end
    //last element is nnz + 1
    row_ptr(nrows + 1) = nnz_count + 1;
endfunction
    
