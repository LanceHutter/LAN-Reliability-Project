%% runTwoSeriesLinkSim.m
% Parameters:
%   K - number of packets in the message
%   p - per-link failure probability (two links in series)
%   N - number of simulation runs
% Returns: average transmissions over N runs

function result = runTwoSeriesLinkSim(K,p,N)         % define function and outputs
    simResults = zeros(1,N);                        % assign vector for N run results
    for i = 1:N                                     % repeat simulation N times
        txAttemptCount = 0;                         % attempt counter
        pktSuccessCount = 0;                        % success counter
        while pktSuccessCount < K                   % continue until K packets succeed
            r1 = rand; r2 = rand;                   % draw success tests for both links
            txAttemptCount = txAttemptCount + 1;    % count this attempt
            while (r1 < p) || (r2 < p)              % if either link fails, retransmit
                r1 = rand; r2 = rand;               % new success tests for both links
                txAttemptCount = txAttemptCount + 1;% count retransmission
            end                                     % exit loop when both succeed
            pktSuccessCount = pktSuccessCount + 1;  % one packet delived
        end                                         % loop until all K succeed
        simResults(i) = txAttemptCount;             % store total attempts
    end                                             % finish all N
    result = mean(simResults);                      % average attempts across all runs
end                                                 
