function mechatronics_lab_monitor()

    clear; clc; close all;


    fprintf('====================================================\n');
    fprintf('  MECHATRONICS LAB ATTENDANCE & UTILIZATION MONITOR \n');
    fprintf('====================================================\n\n');


    logFilename = 'lab_access_log.txt';
    generate_dummy_data(logFilename);

    [weeks, attendance, powerConsumption] = read_log_data(logFilename);

    if isempty(weeks)
        error('Error: Failed to read or parse log data.');
    end


    fprintf('The system tracks performance across %d weeks of the semester.\n', length(weeks));
    minTarget = input('Enter the minimum target student attendance percentage (e.g., 60): ');


    while minTarget < 0 || minTarget > 100
        fprintf('Invalid percentage. Must be between 0 and 100.\n');
        minTarget = input('Enter the minimum target student attendance percentage: ');
    end


    totalWeeks = length(weeks);
    avgAttendance = mean(attendance);
    maxAttendance = max(attendance);
    [minAttendance, minWeekIdx] = min(attendance);


    fprintf('\n------------------ ANALYSIS REPORT ------------------\n');
    fprintf('Average Attendance: %.2f%%\n', avgAttendance);
    fprintf('Peak Attendance: %.2f%%\n', maxAttendance);
    fprintf('Lowest Attendance: %.2f%% (Week %d)\n', minAttendance, weeks(minWeekIdx));


    if avgAttendance >= minTarget
        fprintf('Status: CRITERIA MET. Attendance meets the lecturer''s target performance.\n');
    else
        fprintf('Status: CRITERIA NOT MET. Attendance falls below target. Review course delivery.\n');
    end
    fprintf('-----------------------------------------------------\n\n');


    visualize_data_dynamically(weeks, attendance, powerConsumption, minTarget);
end



function generate_dummy_data(filename)

    if ~exist(filename, 'file')

        data = [
            1,  95.0, 12.5;
            2,  88.5, 11.2;
            3,  82.0, 10.1;
            4,  78.0,  9.5;
            5,  55.0,  6.2;
            6,  90.0, 11.8;
            7,  84.5, 10.5;
            8,  40.0,  4.1;
            9,  75.0,  8.9;
            10, 89.0, 11.0;
            11, 92.0, 12.1;
            12, 65.0,  7.8
        ];

        fileID = fopen(filename, 'w');
        fprintf(fileID, 'Week,Attendance_Pct,Power_kW\n');
        for i = 1:size(data, 1)
            fprintf(fileID, '%d,%.1f,%.1f\n', data(i,1), data(i,2), data(i,3));
        end
        fclose(fileID);
    end
end

function [weeks, attendance, power] = read_log_data(filename)

    weeks = []; attendance = []; power = [];
    fileID = fopen(filename, 'r');
    if fileID == -1
        return;
    end

    fgetl(fileID);


    while ~feof(fileID)
        line = fgetl(fileID);

        if ischar(line)
            tokens = strsplit(line, ',');
            if length(tokens) == 3
                weeks(end+1) = str2double(tokens{1});
                attendance(end+1) = str2double(tokens{2});
                power(end+1) = str2double(tokens{3});
            end
        end
    end
    fclose(fileID);
end

function visualize_data_dynamically(weeks, attendance, power, target)

    figure('Name', 'Mechatronics Lab Performance Dashboard', 'NumberTitle', 'off');

    yTarget = [target, target];

    fprintf('Generating dynamic visualization... please watch the plot window.\n');

        subplot(2,1,1);
        plot(weeks, attendance, 'b-o', 'LineWidth', 2, 'MarkerFaceColor', 'b');
        line([weeks(1), weeks(end)], yTarget, 'Color', 'r', 'LineStyle', '--', 'LineWidth', 1.5);
        grid on;
        xlim([weeks(1)-0.5, weeks(end)+0.5]);
        ylim([0, 110]);
        title('Dynamic Weekly Student Lab Attendance');
        xlabel('Semester Week');
        ylabel('Attendance Percentage (%)');
        legend('Actual Attendance', 'Lecturer Target Threshold', 'Location', 'southeast');


        subplot(2,1,2);
        bar(weeks, power, 'FaceColor', [0.8 0.6 0.2]);
        grid on;
        xlim([weeks(1)-0.5, weeks(end)+0.5]);
        ylim([0, max(power)+3]);
        title('Corresponding Mechatronics Workstation Power Load');
        xlabel('Semester Week');
        ylabel('Power Consumption (kW)');

    fprintf('Visualization complete.\n');
end
