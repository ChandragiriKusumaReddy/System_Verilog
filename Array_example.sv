module test_array();
  int data_da[];
  int data_q[$] , addr_q[$];
  int data_mem[bit[7:0]];
  
  int result;
  bit [7:0]idx;
  
  initial 
    begin
      data_da=new[10];
      foreach(data_da[i])
        data_da[i]={$random}%20;
      $display("da = %p",data_da);
      
      result = data_da.sum;
      $display("Sum of the elements =%d",result);
      
      result = data_da.sum with (int'(item>7));
      $display("no.of items greater than 7 =%d",result);
      
      data_da.sort();
      $display("\nAfter sort data = %p",data_da);
      
      data_da.rsort();
      $display("After sort data = %p",data_da);
      
      data_da.reverse();
      $display("After reverse data = %p",data_da);
      
      data_da.shuffle();
      $display("After shuffle data = %p", data_da);
      
      
      data_q = data_da.min();
      $display("\nAfter calling min , data_q = %p",data_q);
      
      data_q = data_da.max();
      $display("After calling max , data_q = %p",data_q);
      
      data_q = data_da.unique();
      $display("After calling unique , data_q = %p",data_q);
      
      data_q = data_da.find_first with (item<4);
      $display("\nAfter calling find first item with item<4 data_q=%p",data_q);
      
      data_q = data_da.find_last with (item>4);
      $display("After calling find last item with item>4 data_q=%p",data_q);
      
      data_q = data_da.find_first_index with(item>4);
      $display("After calling find first index with item>4 data_q=%p",data_q);
      
      data_q = data_da.find_last_index with (item>4);
      $display("After calling find last index with item>4 data_q=%p",data_q);
      
      data_q = data_da.find with (item>4);
      $display("After calling find with item >4 data_q=%p",data_q);
      
      
      
      
      repeat(10)
        begin
          result = {$random}%100;
          addr_q.push_back(result);
        end
      $display("\nrandom addresses of addr_q=%p\n",addr_q);
      
      for(int i=0;i<10;i++)
        begin
          data_mem[addr_q.pop_front]={$random}%200;
        end
      
      foreach(data_mem[i])
        $display("data_mem[%0d] = %0d",i,data_mem[i]);
      
      if(data_mem.first(idx))
        $display("\n index of the first element is %0d",idx);
      
      $display("first element is %0d",data_mem[idx]);
      
      if(data_mem.last(idx))
        $display("\n index of the last element is %0d",idx);
      
      $display("last element is %0d",data_mem[idx]);
      
    end
endmodule







#output
# KERNEL: da = '{8, 17, 17, 7, 17, 17, 5, 2, 1, 9}
# KERNEL: Sum of the elements =        100
# KERNEL: no.of items greater than 7 =          6
# KERNEL: 
# KERNEL: After sort data = '{1, 2, 5, 7, 8, 9, 17, 17, 17, 17}
# KERNEL: After sort data = '{17, 17, 17, 17, 9, 8, 7, 5, 2, 1}
# KERNEL: After reverse data = '{1, 2, 5, 7, 8, 9, 17, 17, 17, 17}
# KERNEL: After shuffle data = '{17, 17, 1, 9, 7, 17, 5, 2, 8, 17}
# KERNEL: 
# KERNEL: After calling min , data_q = '{1}
# KERNEL: After calling max , data_q = '{17}
# KERNEL: After calling unique , data_q = '{1, 2, 5, 7, 8, 9, 17}
# KERNEL: 
# KERNEL: After calling find first item with item<4 data_q='{1}
# KERNEL: After calling find last item with item>4 data_q='{17}
# KERNEL: After calling find first index with item>4 data_q='{0}
# KERNEL: After calling find last index with item>4 data_q='{9}
# KERNEL: After calling find with item >4 data_q='{17, 17, 9, 7, 17, 5, 8, 17}
# KERNEL: 
# KERNEL: random addresses of addr_q='{18, 97, 29, 12, 89, 26, 97, 22, 85, 55}
# KERNEL: 
# KERNEL: data_mem[12] = 150
# KERNEL: data_mem[18] = 194
# KERNEL: data_mem[22] = 93
# KERNEL: data_mem[26] = 53
# KERNEL: data_mem[29] = 186
# KERNEL: data_mem[55] = 189
# KERNEL: data_mem[85] = 29
# KERNEL: data_mem[89] = 168
# KERNEL: data_mem[97] = 84
# KERNEL: 
# KERNEL:  index of the first element is 12
# KERNEL: first element is 150
# KERNEL: 
# KERNEL:  index of the last element is 97
# KERNEL: last element is 84
