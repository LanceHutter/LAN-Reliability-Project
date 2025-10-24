%% runCustomCompoundNetworkSim.m
% Parameters:
%   K  - number of packets in the message
%   p1 - failure probability on link 1
%   p2 - failure probability on link 2
%   p3 - failure probability on link 3
%   N  - number of simulation runs
% Returns: average transmissions over N runs

function result = runCustomCompoundNetworkSim(K,p1,p2,p3,N)   % define function
    simResults = zeros(1,N);                                  % assign results
    for i = 1:N                                               % repeat simulation N times
        txAttemptCount = 0;                                   % total attempts for this run
        pktSuccessCount = 0;                                  % packets successfully delivered
        while pktSuccessCount < K                             % continue until K packets succeed
            r1 = rand; r2 = rand; r3 = rand;                  % random outcomes for each link
            txAttemptCount = txAttemptCount + 1;              % count transmission attempt

            %success condition: link1 OR link2 in series with link3
            success = (r1 >= p1 || r2 >= p2) && (r3 >= p3);

            while ~success                                     % if failed, retransmit same packet
                r1 = rand; r2 = rand; r3 = rand;               % new random outcomes for all links
                txAttemptCount = txAttemptCount + 1;           % count retransmission
                success = (r1 >= p1 || r2 >= p2) && (r3 >= p3);% re-evaluate success
            end

            pktSuccessCount = pktSuccessCount + 1;             % one packet successfully delivered
        end
        simResults(i) = txAttemptCount;                        % record total transmissions this run
    end
    result = mean(simResults);                                 % average across all runs
end
