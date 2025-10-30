function y = crs_mat_vec(val, col_ind, row_ptr, x, nrows)
    // result vector
    y = zeros(nrows, 1);
    
    // y = Ax using CRS
    for i = 1:nrows
        sum = 0;
        start_idx = row_ptr(i);
        end_idx = row_ptr(i + 1) - 1;
        
        // multiply row i with vector
        for k = start_idx:end_idx
            j = col_ind(k);
            sum = sum + val(k) * x(j);
        end
        //assign the sum to the result vector
        y(i) = sum;
    end
endfunction
