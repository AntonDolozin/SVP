clc;
clear;
start_figure = uifigure( 'Position',[400 400 800 800],'Name', "Menu", "Color", "#36454F");
team_label = uilabel(start_figure, "Text", "Made by Code4Ce","WordWrap","on","FontColor", "#C6E1F2", "Position", [15 770   150 22 ]);
options = uibuttongroup(start_figure, 'Position', [300 400 190 140],'BackgroundColor', 'White', 'Title', 'Zadajte vstup','TitlePosition','centertop', 'ForegroundColor', 'Black', 'FontWeight', 'Bold', 'BorderColor', 'Black', 'BorderWidth', 4 );
end_program_button = uibutton(options, "Text", "Ukonci program", "Position",[5 86 175 22], "ButtonPushedFcn", @(src, event) close(start_figure), "FontColor", 'Black','BackgroundColor', '#fdcb72', 'FontWeight', 'Bold');
statistics_button = uibutton(options, "Text","Spust' funkciu Statistika", "Position",[5 59 175 22], "FontColor", 'Black','BackgroundColor', 'Yellow', 'FontWeight', 'Bold');
if isfile('DataInput/SVP-Statistika.xlsx') && isfile('Statistika.m')
  statistics_button.ButtonPushedFcn = @(src, event) run('Statistika.m');

else
    statistics_button.ButtonPushedFcn = @(src, event) uialert(start_figure, "Nemame k dispozicii vstupne udaje.", "Nespravny vstup");
end


matrices_button = uibutton(options,"Text", "Spust' funkciu Matice", "Position", [5 32 175 22], "FontColor", 'Black','BackgroundColor', 'Yellow', 'FontWeight', 'Bold');
graph_button = uibutton(options,"Text", "Spust' funkciu Grafy", "Position", [5 5 175 22], "FontColor", 'Black','BackgroundColor', 'Yellow', 'FontWeight', 'Bold');
check = [isfile('Matice.m')  isfile('Grafy.m')];
if check(1) == false
    matrices_button.ButtonPushedFcn = @(src, event) uialert(start_figure, "Nemame k dispozicii funkciu matice.", "Nespravny vstup");
else
    matrices_button.ButtonPushedFcn = @(src, event) Matice();
end
if check(2) == false
    graph_button.ButtonPushedFcn = @(src, event) uialert(start_figure, "Nemame k dispozicii funkciu Grafy.", "Nespravny vstup");
else
    graph_button.ButtonPushedFcn = @(src, event) run('Grafy.m')
end

