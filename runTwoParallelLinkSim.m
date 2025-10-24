%% runTwoParallelLinkSim.m
% Parameters:
%   K - number of packets in the message
%   p - per-link failure probability (two links in parallel)
%   N - number of simulation runs
% Returns: average transmissions over N runs

function result = runTwoParallelLinkSim(K,p,N)         % define function
    simResults = zeros(1,N);                           % assign results
    for i = 1:N                                        % repeat simulation N times
        txAttemptCount = 0;                            % attempt counter
        pktSuccessCount = 0;                           % delivered packet counter
        while pktSuccessCount < K                      % keep going until K succeed
            r1 = rand; r2 = rand;                      % trial outcomes for both parallel links
            txAttemptCount = txAttemptCount + 1;       % count transmission
            while (r1 < p) && (r2 < p)                 % if both links fail retransmit
                r1 = rand; r2 = rand;                  % new trial outcomes for both links
                txAttemptCount = txAttemptCount + 1;   % count the retransmission
            end                                        % exit when at least one link succeeds
            pktSuccessCount = pktSuccessCount + 1;     % one packet delivered
        end                                            % repeat for all K 
        simResults(i) = txAttemptCount;                % store attempts for this run
    end                                                % finish all runs
    result = mean(simResults);                         % average attempts across runs
end                                                    % end function
