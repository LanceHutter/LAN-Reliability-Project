%% Function runSingleLinkSim()
% Parameters
%  K - the number of packets in the application message
%  p - the probability of failure 
%  N - the number of simulations to run
%
% Returns: the average numeric result across the total simulations

function result = runSingleLinkSim(K,p,N)

    simResults = ones(1,N); % results
    
    for i=1:N
        txAttemptCount = 0; % transmission count
        pktSuccessCount = 0; % packets successfull count
    
        while pktSuccessCount < K
            
            r = rand; % generate random number 
            txAttemptCount = txAttemptCount + 1; % attempt count
        
            % while unsuccesfull (r < p)
            while r < p
                r = rand; % transmit again
                txAttemptCount = txAttemptCount + 1; % increment attempt counter
            end
        
            pktSuccessCount = pktSuccessCount + 1; % increment success count
        end
    
        simResults(i) = txAttemptCount; % total number of attempted transmissions
    end

    result = mean(simResults);
end