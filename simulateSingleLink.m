%% simulateSingleLink.m

K_values = [1 5 15 50 100];                         % K values 
p_values = 0:0.05:0.9;                              % failure probabilities
N = 1000;                                           % number of simulation iterations
C = lines(numel(K_values));                         % color set 

figAll = figure; hold on;                           % combined figure 
set(gca,'YScale','log');                            % log scale
xlabel('p'); ylabel('Avg transmissions');           % axis labels
title('(All K values)');        % title for combined figure

for idx = 1:numel(K_values)                         % loop through each K
    K = K_values(idx);                              % current K value
    calcResults = K ./ (1 - p_values);              % theoretical mean
    simResults  = arrayfun(@(pp) runSingleLinkSim(K,pp,N), p_values); % simulate over p

    f = figure;                                     % new figure for this K
    semilogy(p_values, calcResults, '-', 'Color', C(idx,:), 'LineWidth', 1.5); hold on; % calc line
    semilogy(p_values, simResults,  'o', 'Color', C(idx,:), 'MarkerFaceColor','none');  % sim circles
    xlabel('p'); ylabel('Avg transmissions');       % axis labels
    set(gca,'YScale','log');                        % log scale on per-K plot
    title(['K = ' num2str(K)]);% add title showing K value

    figure(figAll);                                 % switch back to combined figure
    semilogy(p_values, calcResults, '-', 'Color', C(idx,:), 'LineWidth', 1.5);          % add calc
    semilogy(p_values, simResults,  'o', 'Color', C(idx,:), 'MarkerFaceColor','none');  % add sim
end                                                 % next K
