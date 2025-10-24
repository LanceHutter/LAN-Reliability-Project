%% simulateCustomCompoundNetwork.m

K_values = [1 5 10];                            % K values
p_values = 0.01:0.05:0.99;                      % range for variable link probability
N = 1000;                                       % number of simulation runs
C = lines(numel(K_values));                     % color set 

% Configuration table
% NaN indicates the link that varies in that figure
configs = {
    'p3', 0.10, 0.60, NaN;                      % Figure 1: vary 
    'p3', 0.60, 0.10, NaN;                      % Figure 2: vary p3 
    'p2', 0.10, NaN, 0.60;                      % Figure 3: vary p2
    'p2', 0.60, NaN, 0.10;                      % Figure 4: vary p2
    'p1', NaN, 0.10, 0.60;                      % Figure 5: vary p1 
    'p1', NaN, 0.60, 0.10                       % Figure 6: vary p1 
};

% Loop through each figure configuration
for fig = 1:size(configs,1)                     % run through six setups
    vary = configs{fig,1};                      % link being varied 
    p1 = configs{fig,2}; p2 = configs{fig,3}; p3 = configs{fig,4}; % fixed link values

    figure; hold on;                            % create new figure 
    set(gca,'YScale','log');                    % set y-axis to logarithmic scale
    title(['Figure ' num2str(fig) ': varying ' vary]); % figure title
    xlabel(vary); ylabel('Avg transmissions');  % label axes

    for k = 1:numel(K_values)                   % loop over K = 1, 5, 10
        K = K_values(k);                        % current K value

        % Run simulations 
        switch vary
            case 'p1'                           % vary p1
                simResults = arrayfun(@(p1) runCustomCompoundNetworkSim(K,p1,p2,p3,N), p_values);
            case 'p2'                           % vary p2
                simResults = arrayfun(@(p2) runCustomCompoundNetworkSim(K,p1,p2,p3,N), p_values);
            case 'p3'                           % vary p3
                simResults = arrayfun(@(p3) runCustomCompoundNetworkSim(K,p1,p2,p3,N), p_values);
        end

        % Plot simulated results
        semilogy(p_values, simResults, 'o', ...
            'Color', C(k,:), 'MarkerFaceColor','none'); % one curve per K
    end                                           % end of K loop
end                                               % end of figure loop
