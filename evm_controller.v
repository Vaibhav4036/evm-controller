
module evm_controller(
     input clk, reset, voter_enable,
     input [2:0] candidate_buttons,
     input confirm, cancel, result_enable,
     output reg [3:0] votes_0, 
     output reg [3:0] votes_1, 
     output reg [3:0] votes_2,
     output reg [3:0] total_votes
    );
// FSM States
parameter IDLE = 3'b000; // waiting for voter
parameter READY = 3'b001; // Waiting for candidate
parameter SELECTED = 3'b010; // Candidiate selected 
parameter VOTED = 3'b011; // Vote registered 
parameter RESULT = 3'b100; // Display results 

reg [1:0] selected_candidate;
reg [2:0] state;
reg [2:0] next_state;
reg selection_valid;

// Sequential FSM logic
always@ (posedge clk or posedge reset)
begin 
   if(reset)
     state <= IDLE;
   else 
     state <= next_state;
end
// Combinational next_state logic
always@ (*)
begin 
   next_state = state;
   
   case(state)
   
       IDLE: 
             begin 
                 if(result_enable == 1)
                   next_state = RESULT;
                 else if((voter_enable == 1'b1) && (total_votes < 4'd8))
                    next_state = READY;
                 else
                    next_state = IDLE;
             end
       READY:
             begin 
               if(voter_enable == 1'b0)
                 next_state = IDLE;
               else if(candidate_buttons == 3'b001 ||
                       candidate_buttons == 3'b010 ||
                       candidate_buttons == 3'b100)
                  next_state = SELECTED;
               else
                 next_state = READY;
             end
       SELECTED:
            begin
              if(voter_enable == 1'b0)
               next_state = IDLE;
              else if(cancel)
               next_state = READY;
              else if(confirm && selection_valid)
                next_state = VOTED;
              else
                 next_state = SELECTED;
            end
        VOTED:
             begin 
              if(voter_enable == 1)
                next_state = VOTED;
              else
                next_state = IDLE;
             end
        RESULT:
             begin 
              if(result_enable == 1)
               next_state = RESULT;
              else
                next_state = IDLE;
             end
        default: next_state = IDLE;
     endcase
end
// Sequential Candidate Storage Block
always@ (posedge clk or posedge reset)
begin 
 if(reset)
  begin 
   selected_candidate <= 2'b00;
   selection_valid <= 1'b0;
  end
  else if (((state == READY) || (state == SELECTED)) && voter_enable == 1'b0)
   begin 
       selected_candidate <= 2'b00;
       selection_valid <= 1'b0;
   end
   else if((state == SELECTED) && cancel)
    begin
      selected_candidate <= 2'b00;
      selection_valid <= 1'b0;
    end 
   else if((state == SELECTED) && confirm && selection_valid)
     begin  
        selection_valid <= 1'b0;
     end
   else if ((state == READY) || (state == SELECTED))
   begin 
     if(candidate_buttons==3'b011 ||
        candidate_buttons==3'b101 ||
        candidate_buttons==3'b110 ||
        candidate_buttons==3'b111)
       begin 
         selected_candidate <= 2'b00;
         selection_valid <= 1'b0;
       end
     else if(candidate_buttons == 3'b001)
      begin 
        selected_candidate <= 2'b00;
        selection_valid <= 1'b1;
      end
     else if(candidate_buttons == 3'b010)
      begin 
        selected_candidate <= 2'b01;
        selection_valid <= 1'b1;
      end 
     else if(candidate_buttons == 3'b100)
      begin 
        selected_candidate <= 2'b10;
        selection_valid <= 1'b1;
      end
   end
end
// Votes Counting
always@ (posedge clk or posedge reset)
begin 
  if(reset)
  begin 
    votes_0 <= 4'd0;
    votes_1 <= 4'd0;
    votes_2 <= 4'd0;
    total_votes <= 4'd0;
   end
   else if((state == SELECTED)&& confirm && selection_valid && (total_votes<4'd8))
   begin 
     case(selected_candidate)
     2'b00: votes_0 <= votes_0 + 1'b1;
     2'b01: votes_1 <= votes_1 + 1'b1;
     2'b10: votes_2 <= votes_2 + 1'b1;
     default: ;
     endcase
     total_votes <= total_votes + 1'b1;
   end
end
endmodule
