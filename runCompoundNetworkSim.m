%% runCompoundNetworkSim.m
% Parameters:
%   K - number of packets in the message
%   p - per-link failure probability 
%   N - number of simulation runs
% Returns: average transmissions over N runs

function result = runCompoundNetworkSim(K,p,N)         % define function
    simResults = zeros(1,N);                           % assign results
    for i = 1:N                                        % repeat simulation N times
        txAttemptCount = 0;                            % total attempts in this run
        pktSuccessCount = 0;                           % delivered packet counter
        while pktSuccessCount < K                      % keep going until K succeed
            % Draw outcomes for transmission attempt
            rA = rand; rB = rand; rC = rand;          % three links random trials
            txAttemptCount = txAttemptCount + 1;      % count 

            % Success if link 1 or link 2 and link 3 P is greater or equalto random rand
            success = (rA >= p || rB >= p) && (rC >= p);

            while ~success                              % if  failed retransmit same packet
                rA = rand; rB = rand; rC = rand;        % new trials for all links
                txAttemptCount = txAttemptCount + 1;    % count retransmission
                success = (rA >= p || rB >= p) && (rC >= p); % re-evaluate success
            end

            pktSuccessCount = pktSuccessCount + 1;      % packet delivered
        end
        simResults(i) = txAttemptCount;                 % count
    end
    result = mean(simResults);                          % average attempts
end
