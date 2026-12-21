module evm_controller_tb;
reg clk, reset, voter_enable;
reg [2:0] candidate_buttons;
reg confirm, cancel, result_enable;
wire [3:0] votes_0;
wire [3:0] votes_1;
wire [3:0] votes_2;
wire [3:0] total_votes;

evm_controller uut (
                 .clk(clk),
                 .reset(reset),
                 .voter_enable(voter_enable),
                 .candidate_buttons(candidate_buttons),
                 .confirm(confirm),
                 .cancel(cancel),
                 .result_enable(result_enable),
                 .votes_0(votes_0),
                 .votes_1(votes_1),
                 .votes_2(votes_2),
                 .total_votes(total_votes));
initial 
begin 
$monitor ($time,"state=%b,voter_enable=%b,votes_0=%b,votes_1=%b,votes_2=%b,total_votes=%b,confirm=%b,cancel=%b,candidate_buttons=%b,result_enable=%b",
               uut.state,voter_enable,votes_0,votes_1,votes_2,total_votes,confirm,cancel,candidate_buttons,result_enable);
clk = 0;
forever #5 clk = ~clk;
end

initial 
begin 
  reset= 1'b1;
  voter_enable = 1'b0;
  candidate_buttons = 3'b000;
  confirm = 1'b0;
  cancel = 1'b0;
  result_enable = 1'b0;
  
  #22 reset = 1'b0;
end
// Test Scenario:
initial 
begin 
wait(reset == 1'b0);

// Voter 1
@(negedge clk); 
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b001;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Voter 2
@(negedge clk); 
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b010;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Voter 3 
@(negedge clk); 
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b100;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Voter 4
@(negedge clk);
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b001;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Invalid Selection Test
@(negedge clk);
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b001;

@(negedge clk);
candidate_buttons = 3'b011;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// No Selection Confirmation Test 
@(negedge clk);
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Duplicate Confirmation 
@(negedge clk);
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b001;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Cancel Functionality Test (Voter 5)
@(negedge clk);
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b001; // Selects Candidate 0
  
@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
cancel = 1'b1;

@(negedge clk);
cancel = 1'b0;

@(negedge clk);
candidate_buttons = 3'b010; // Selects Candidate 1

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Voter 6
@(negedge clk);
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b100;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Voter 8
@(negedge clk);
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b010;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

// Ninth Vote / Maximum Capacity Test
@(negedge clk);
voter_enable = 1'b1;

@(negedge clk);
candidate_buttons = 3'b100;

@(negedge clk);
candidate_buttons = 3'b000;

@(negedge clk);
confirm = 1'b1;

@(negedge clk);
confirm = 1'b0;

@(negedge clk);
voter_enable = 1'b0;

//Result Enable Test
@(negedge clk);
result_enable = 1'b1;

@(negedge clk);
result_enable = 1'b0;

// Reset Functionality Test
@(negedge clk);
reset = 1'b1;

@(negedge clk);
reset = 1'b0;

#20 $finish; 
end
endmodule
