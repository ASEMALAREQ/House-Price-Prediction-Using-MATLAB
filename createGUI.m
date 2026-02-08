    function createGUI(theta, y_test, y_pred)
    % Create the figure for the GUI
    f = figure('Name', 'House Price Prediction', 'Position', [500, 300, 450, 350], 'NumberTitle', 'off', 'MenuBar', 'none');
    % Create labels for the input fields
    uicontrol('Style', 'text', 'String', 'Average Number of Rooms (RM)', 'HorizontalAlignment', 'left', 'FontSize', 10, 'Position', [50, 280, 220, 20]);
    uicontrol('Style', 'text', 'String', 'Proportion (AGE) of Houses ', 'HorizontalAlignment', 'left', 'FontSize', 10, 'Position', [50, 240, 190, 20]);
    uicontrol('Style', 'text', 'String', 'Property Tax Rate (TAX)', 'HorizontalAlignment', 'left', 'FontSize', 10, 'Position', [50, 200, 170, 20]);
    uicontrol('Style', 'text', 'String', 'Percentage of Lower Status Population', 'HorizontalAlignment', 'left', 'FontSize', 10, 'Position', [50, 160, 250, 20]);
    % label for student names
    uicontrol('Style', 'text', 'String', 'Tariq', 'HorizontalAlignment', 'left', 'FontSize', 10, 'Position', [10, 10, 40, 20]);
    uicontrol('Style', 'text', 'String', 'Asem', 'HorizontalAlignment', 'left', 'FontSize', 10, 'Position', [400, 10, 40, 20]);
    
    % Input fields for user data
    rm_input = uicontrol('Style', 'edit', 'FontSize', 10, 'Position', [310, 280, 100, 20]);
    age_input = uicontrol('Style', 'edit', 'FontSize', 10, 'Position', [310, 240, 100, 20]);
    tax_input = uicontrol('Style', 'edit', 'FontSize', 10, 'Position', [310, 200, 100, 20]);
    lstat_input = uicontrol('Style', 'edit', 'FontSize', 10, 'Position', [310, 160, 100, 20]);
    
    % Button to predict house price
    predict_button = uicontrol('Style', 'pushbutton', 'String', 'Predict Price', 'Position', [150, 100, 150, 40], 'FontSize', 13, ...
        'Callback', @(src, event) predictPrice(src, event, theta, rm_input, age_input, tax_input, lstat_input, y_test, y_pred));
    
    % Output label for predicted price
    uicontrol('Style', 'text', 'String', 'Predicted House Price: ', 'FontSize', 12, 'Position', [50, 70, 190, 20]);
    output_label = uicontrol('Style', 'text', 'String', '$0.00', 'FontSize', 12, 'Position', [250, 70, 120, 20]);
    
    % Button to show the plot (hidden initially)
    plot_button = uicontrol('Style', 'pushbutton', 'String', 'Show Plot', 'Position', [150, 10, 150, 40], 'FontSize', 13, ...
        'Callback', @(src, event) showPlot(src, event, y_test, y_pred), 'Visible', 'off');
    
    % Callback function to predict house price
    function predictPrice(~, ~, theta, rm_input, age_input, tax_input, lstat_input, y_test, y_pred)
        % Get user input
        rm = str2double(get(rm_input, 'String'));
        age = str2double(get(age_input, 'String'));
        tax = str2double(get(tax_input, 'String'));
        lstat = str2double(get(lstat_input, 'String'));

        % Check if inputs are valid
    % Check if inputs are valid
    if isempty(rm) || isempty(age) || isempty(tax) || isempty(lstat) || isnan(rm) || isnan(age) || isnan(tax) || isnan(lstat)
        errordlg('Please enter valid numeric values for all inputs.');
        return;  % Exit the function if inputs are invalid
    end

        % Prepare input features with intercept term (1)
        X_new = [1, rm, age, tax, lstat];

        % Make prediction using the model
        prediction = X_new * theta;

        % Display the predicted price
        set(output_label, 'String', sprintf('$%.3f', prediction));

        % Enable the plot button after prediction
        set(plot_button, 'Visible', 'on');
    end

    % Callback function to show plot
    function showPlot(~, ~, y_test, y_pred)
        % Create the plot
        figure;
        plot(y_test, 'ro', 'MarkerFaceColor', 'r'); % Actual prices (red circles)
        hold on;
        plot(y_pred, 'b*'); % Predicted prices (blue stars)
        xlabel('Index');
        ylabel('House Price');
        title('Actual vs. Predicted House Prices');
        legend('Actual Prices', 'Predicted Prices');
        grid on;
    end
end
