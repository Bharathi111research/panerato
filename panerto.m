% Pareto Analysis for Scenario I - Infected Averted
clear; clc; close all;

% Data from your table
strategies = {'Strategy 1', 'Strategy 2', };
infected_averted = [5327,5429];
costs = [330.58,73.0697];

% Sort data in descending order of infected averted
[infected_sorted, sort_idx] = sort(infected_averted, 'descend');
strategies_sorted = strategies(sort_idx);
costs_sorted = costs(sort_idx);

% Calculate cumulative values
cumulative_infected = cumsum(infected_sorted);
total_infected = sum(infected_sorted);
cumulative_percentage = (cumulative_infected / total_infected) * 100;

% Display results in table format
fprintf('Pareto Analysis for Scenario III\n');
fprintf('===============================\n');
fprintf('Strategy\tInfected Averted\tCumulative\t%% of Total\tCumulative %%\n');
fprintf('--------\t---------------\t----------\t----------\t-------------\n');

for i = 1:length(strategies_sorted)
    fprintf('%s\t\t%d\t\t%d\t\t%.1f%%\t\t%.1f%%\n', ...
            strategies_sorted{i}, infected_sorted(i), cumulative_infected(i), ...
            (infected_sorted(i)/total_infected)*100, cumulative_percentage(i));
end

fprintf('\nTotal Infected Averted: %d\n', total_infected);

% Create Pareto chart
figure('Position', [100, 100, 900, 600]);

% Create two y-axes
yyaxis left
b = bar(1:length(infected_sorted), infected_sorted, 'b', 'FaceAlpha', 0.7);
ylabel('Evaders Averted', 'FontSize', 12, 'FontWeight', 'bold');
ylim([0, max(infected_sorted)*1.2]);

% Add value labels on bars
for i = 1:length(infected_sorted)
    text(i, infected_sorted(i) + 5, num2str(infected_sorted(i)), ...
         'HorizontalAlignment', 'center', 'FontWeight', 'bold');
end

yyaxis right
p = plot(1:length(cumulative_percentage), cumulative_percentage, ...
         'r-o', 'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'red');
ylabel('Cumulative Percentage (%)', 'FontSize', 12, 'FontWeight', 'bold');
ylim([0, 105]);

% Add percentage labels on line
for i = 1:length(cumulative_percentage)
    text(i, cumulative_percentage(i) + 3, ...
         sprintf('%.1f%%', cumulative_percentage(i)), ...
         'HorizontalAlignment', 'center', 'Color', 'red', 'FontWeight', 'bold');
end

% Add 80% threshold line
hold on;
plot([0.5, length(infected_sorted)+0.5], [80, 80], 'k--', 'LineWidth', 1.5);
text(length(infected_sorted)+0.1, 80, '80% Threshold', ...
     'Color', 'k', 'FontWeight', 'bold');

% Customize x-axis
xlim([0.5, length(infected_sorted)+0.5]);
xticks(1:length(strategies_sorted));
xticklabels(strategies_sorted);
xlabel('Intervention Strategies', 'FontSize', 12, 'FontWeight', 'bold');

% Add title and grid
title('Pareto Analysis: Evaders Averted by Strategy (Scenario I)', ...
      'FontSize', 14, 'FontWeight', 'bold');
grid on;

% Add legend
legend([b, p], 'Infected Averted', 'Cumulative %', ...
       'Location', 'northwest');

% Cost-effectiveness analysis display
fprintf('\nCost-Effectiveness Analysis:\n');
fprintf('============================\n');
for i = 1:length(strategies_sorted)
    cost_per_smoker = costs_sorted(i) / infected_sorted(i);
    fprintf('%s: %.4f cost per smoker averted\n', ...
            strategies_sorted{i}, cost_per_smoker);
end

% Highlight the Pareto-optimal strategy
pareto_strategy = strategies_sorted{1};
fprintf('\n✅ PARETO RECOMMENDATION:\n');
fprintf('   Focus on %s (accounts for %.1f%% of total impact)\n', ...
        pareto_strategy, cumulative_percentage(1));