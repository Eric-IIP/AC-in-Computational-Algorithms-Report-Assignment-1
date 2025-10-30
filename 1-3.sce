// gets symmetric A matrix stores it into CRS format, A(D) in 1d array, 
// performs matrix-vector multip z2 = ( AL + AD +AL^T ) * x 
function z2 = symmetric_matvec_mult(A, x, n)
    // diagonal of A in 1d array
    AD = zeros(n, 1);
    for i = 1:n
        AD(i) = A(i, i);
    end
    
    // lower part of A no need for upper since same
    AL = sparse([], [], [n, n]);
    for i = 1:n
        for j = 1:(i-1)
            if A(i, j) ~= 0 then
                AL(i, j) = A(i, j);
            end
        end
    end
    // AL to CRS format
    exec('1-1.sce');
    [AL, val, col_ind, row_ptr] = sparse_to_crs(AL);
    // z2 = (AL + AD + AL^T) * x using CRS format
    z2 = zeros(n, 1);
    // AL * x
    for i = 1:n
        sum = 0;
        start_idx = row_ptr(i);
        end_idx = row_ptr(i + 1) - 1;
        
        for k = start_idx:end_idx
            j = col_ind(k);
            sum = sum + val(k) * x(j);
        end
        
        z2(i) = sum;
    end
    
    // Add AD * x (diagonale multip)
    for i = 1:n
        z2(i) = z2(i) + AD(i) * x(i);
    end
    
    // Add AL^T * x (transpose multip)
    for i = 1:n
        start_idx = row_ptr(i);
        end_idx = row_ptr(i + 1) - 1;
        
        for k = start_idx:end_idx
            j = col_ind(k);
            z2(j) = z2(j) + val(k) * x(i);
        end
    end
endfunction
