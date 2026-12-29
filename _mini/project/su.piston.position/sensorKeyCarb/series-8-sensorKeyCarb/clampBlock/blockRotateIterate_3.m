% octave -q blockRotateIterate_3.m
% derived from blockRotateIterate_2.m
%
% None of this warning() stuff supresses the FALLBACK message which
% comes from the plot package on apple si m1, m2,...?
%warning("off", "FALLBACK")
%warning("off", "warning-id")
% [~, id] = lastwarn()
%
% Three mounts and the center of rotation
%         Right        Left         Rear
mounts = [85.73 12.72; 15.87 12.72; 66.98 78.14];
key = [50.80 10.1]; % at 1,1" radius from center
vent = [68.76 16.7]; % at 1,1" radius from center
center = [50.80 38.10];
%theta = pi/4;  % 45 degrees counterclockwise
theta = 0.71 * pi;  % test angle
theta = theta + 0.004 - 0.0005 -0.00003; % learned via multiple trials
theta_increment = -0.0001;
theta_increment = -0.00001;
theta_increment = 0;
total_increment = 0;

printf("key\n")
disp(key);
printf("vent\n")
disp(vent);

rk = 1.1 * 25.4; % radius at key
rm = 1.7 * 25.4; % radius at mount
t = linspace(0, 2*pi, 200);
%t = linspace(0, 2*pi, 5);
% Note use of non-conjugate transpose operator [].'
circle_key = [(center(1) + rk*cos(t)); (center(2) + rk*sin(t))].';
circle_mount = [(center(1) + rm*cos(t)); (center(2) + rm*sin(t))].';

%plot(cos(t), sin(t));
%axis equal;

%for i = 1:3 % third iteration lands at m~=0
for i = 1:1 % close enough
  
  R = [cos(theta), -sin(theta);
       sin(theta),  cos(theta)];
  
  rot_mounts = (mounts - center) * R' + center;
  rot_key = (key - center) * R' + center;
  rot_vent = (vent - center) * R' + center;

	%                   [left, bottom, width, height]
  %figure ("position", [100, 100, 800, 600]);
  figure ("position", [1500, 100, 400, 400]);
  plot(center(1), center(2), 'kx', 'MarkerSize', 10, 'LineWidth', 2);
	axis([0 100 0 100]);
  axis equal; grid on;
  hold on;
% legend("autoupdate", "off");
	plot(circle_mount(:,1), circle_mount(:,2), 'handlevisibility', 'off', 'wp', 'MarkerFaceColor', 'y');
	plot(circle_key(:,1), circle_key(:,2), 'handlevisibility', 'off', 'wp', 'MarkerFaceColor', 'g');
% legend("autoupdate", "on");
  plot(mounts(:,1), mounts(:,2), 'bo', 'MarkerFaceColor', 'b');
  plot(key(:,1), key(:,2), 'kh', 'MarkerFaceColor', 'b');
  plot(vent(:,1), vent(:,2), 'ks', 'MarkerFaceColor', 'b');
  plot(rot_mounts(:,1), rot_mounts(:,2), 'ro', 'MarkerFaceColor', 'r');
  plot(rot_key(:,1), rot_key(:,2), 'kh', 'MarkerFaceColor', 'r');
  plot(rot_vent(:,1), rot_vent(:,2), 'ks', 'MarkerFaceColor', 'r');
  legend('Center', 'Original mounts', 'Original key', 'Original vent', 'Rotated mounts', 'Rotated key', 'Rotated vent', 'location', 'northwest');
	drawnow;
	print("-S640,480", "rotation_1.png", "-dpng")
	pause(0.500); % sleep 500 milliseconds
  
	% calculate slope of Left to Rear line
	m = (rot_mounts(3,2) - rot_mounts(2,2))/(rot_mounts(3,1) - rot_mounts(2,1));
  printf("slope is %g for theta %g radians\n", m, theta);
  printf("total theta_increment %g radians\n", total_increment);
	printf("\ncenter mm\n")
  disp(center);
	printf("rotated_mounts mm\n")
  disp(rot_mounts);
	printf("rotated_key mm\n")
  disp(rot_key);
	printf("rotated_vent mm\n")
  disp(rot_vent);

	printf("\ncenter in\n")
  disp(center / 25.4);
	printf("rotated_mounts in\n")
  disp(rot_mounts / 25.4);
	printf("rotated_key in\n")
  disp(rot_key / 25.4);
	printf("rotated_vent in\n")
  disp(rot_vent / 25.4);

%  pause;
%  prompt = ["\nPress Enter for iteration ", int2str(i+1), ":"];
%  input(prompt, "s");
%  input("Press Enter for next iteration: ", "s");
  theta = theta + theta_increment;
  total_increment = total_increment + theta_increment;
endfor

offset0 = [rot_mounts(3,1) rot_mounts(3,2)];
printf("\n offset0 mm\n")
disp(offset0);

%offsetE = [7/16. 7/16.]; % allow for 5/16" countersink with 1/8" collar
offsetE = [7/16. (3-((max(rot_mounts(:,2)) - min(rot_mounts(:,2)))/25.4))/2]; % allow for 5/16" countersink with 1/8" collar
printf(" offsetE in\n")
disp(offsetE);

shift_center = ((center - offset0) / 25.4) + offsetE;
printf(" shifted_center in\n")
disp(shift_center);

shift_mounts = ((rot_mounts - offset0) / 25.4) + offsetE;
printf(" shifted_mounts in\n")
disp(shift_mounts);

shift_key = ((rot_key - offset0) / 25.4) + offsetE;
printf(" shifted_key in\n")
disp(shift_key);

shift_vent = ((rot_vent - offset0) / 25.4) + offsetE;
printf(" shifted_vent in\n")
disp(shift_vent);

shift_cmount = ((circle_mount - offset0) / 25.4) + offsetE;
%printf(" shifted_cmount in\n")
%disp(shift_cmount);

shift_ckey = ((circle_key - offset0) / 25.4) + offsetE;
%printf(" shifted_ckey in\n")
%disp(shift_ckey);

  figure ("position", [1500, 100, 400, 400]);
  plot(shift_center(1), shift_center(2), 'kx', 'MarkerSize', 10, 'LineWidth', 2);
	axis([0 6 0 3]);
  axis equal; grid on;
  hold on;
% legend("autoupdate", "off");
	plot(shift_cmount(:,1), shift_cmount(:,2), 'handlevisibility', 'off', 'wp', 'MarkerFaceColor', 'y');
	plot(shift_ckey(:,1), shift_ckey(:,2), 'handlevisibility', 'off', 'wp', 'MarkerFaceColor', 'g');
% legend("autoupdate", "on");
  plot(shift_mounts(:,1), shift_mounts(:,2), 'ko', 'MarkerFaceColor', 'r');
  plot(shift_key(:,1), shift_key(:,2), 'kh', 'MarkerFaceColor', 'r');
  plot(shift_vent(:,1), shift_vent(:,2), 'ks', 'MarkerFaceColor', 'r');
  legend('Shifted Center', 'Shifted mounts', 'Shifted key', 'Shifted vent', 'location', 'northeast');
	drawnow;
	print("-S640,480", "block_1.png", "-dpng")
	pause(0.500); % sleep 500 milliseconds
  

pause % provides access to annotation buttons in plot
input("\nPress Enter to quit: ", "s");
%pause

%input("Press Enter to exit: ", "s");
% From Freecad drawing: block.2
%%Right point
%X: 85.73 mm
%Y: 12.72 mm
%Z: 9.52 mm
%%
%%Left point
%X: 15.87 mm
%Y: 12.72 mm
%Z: 9.52 mm%
%%Rear point
%X: 66.98 mm
%Y: 78.14 mm
%Z: 9.52 mm%
%%Key point
%X: 50.80 mm
%Y: 10.10 mm
%Z: 9.52 mm%
%%Vent point
%X: 68.76 mm
%Y: 16.70 mm
%Z: 9.53 mm
%%Center point
%X: 50.80 mm
%Y: 38.10 mm
%Z: 9.52 mm%
%
%
%
%  FINAL SOLUTION:
% Press Enter for iteration 3:
% slope is 5.53192e-06 for theta 2.23401 radians
% total theta_increment -2e-05 radians
% 
% center mm
%    50.800   38.100
% rotated_mounts mm
%    49.2951   81.2507
%    92.3046   26.1998
%     9.2865   26.1994
% rotated_key mm
%    72.864   55.338
% rotated_vent mm
%    56.606   65.428
% 
% center in
%    2.0000   1.5000
% rotated_mounts in
%    1.9408   3.1988
%    3.6340   1.0315
%    0.3656   1.0315
% rotated_key in
%    2.8687   2.1787
% rotated_vent in
%    2.2286   2.5759
%
% SHIFTED COORDINATES FOR MACHINING BLOCK
% 
%  offset0 mm
%     9.2865   26.1994
%  offsetE in
%    0.4375   0.4163
%
%  shifted_center in
%    2.0719   0.8848
%  shifted_mounts in
%    2.0126   2.5837
%    3.7059   0.4163
%    0.4375   0.4163
%  shifted_key in
%    2.9406   1.5635
%  shifted_vent in
%    2.3005   1.9607
%
%    
