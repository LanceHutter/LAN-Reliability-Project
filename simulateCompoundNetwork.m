%% simulateCompoundNetwork.m

K_values = [1 5 15 50 100];                         % K values to evaluate
p_values = 0:0.05:0.9;                              % failure probabilities to sweep
N = 1000;                                           % number of simulation iterations
C = lines(numel(K_values));                         % colors ss

figAll = figure; hold on;                           % combined figure for all K
set(gca,'YScale','log');                            % log y-scale
xlabel('p'); ylabel('Avg transmissions');           % axis labels
title('Compound Network (All K values)');           % figure title

for idx = 1:numel(K_values)                         % loop through each K
    K = K_values(idx);                              % current K value
    simResults = arrayfun(@(pp) runCompoundNetworkSim(K,pp,N), p_values); % simulate over p

    f = figure;                                     % new figure for this K
    semilogy(p_values, simResults, 'o', ...         % plot simulated points 
        'Color', C(idx,:), 'MarkerFaceColor','none');
    xlabel('p'); ylabel('Avg transmissions');       % axis labels
    set(gca,'YScale','log');                        % log scale on per-K plot
    title(['Compound Network, K = ' num2str(K)]);   % per-K title 

    figure(figAll);                                 % switch to combined figure
    semilogy(p_values, simResults, 'o', ...         % combine points
        'Color', C(idx,:), 'MarkerFaceColor','none');
end
