
files = {'centerline_25.xy', 'centerline_50.xy', 'centerline_100.xy'};
names = {'25 x 25', '50 x 50', '100 x 100'};

yg = [0 .0547 .0625 .0703 .1016 .1719 .2813 .4531 .5 .6172 .7344 .8516 .9531 .9609 .9688 .9766 1]';
ug = [0 -.03717 -.04192 -.04775 -.06434 -.10150 -.15662 -.21090 -.20581 -.13641 .00332 .23151 .68717 .73722 .78871 .84123 1]';

figure, hold on
for k = 1:3
    txt = strrep(fileread(files{k}), char(13), '');
    block = regexp(txt, '"centerline"\)(.*?)\n\)', 'tokens', 'once');
    d = sscanf(block{1}, '%f', [2 Inf])';
    % some exports list velocity first, position second
    if contains(txt, '"X Velocity" "Position"')
        d = d(:, [2 1]);
    end
    d = sortrows(d, 1);
    err = abs(interp1(d(:,1), d(:,2), yg) - ug);
    fprintf('%-10s max error %.4f   mean error %.4f\n', names{k}, max(err), mean(err));
    plot(d(:,2), d(:,1), 'LineWidth', 1.2)
end
plot(ug, yg, 'ko')
xlabel('u / U_{lid}'), ylabel('y / L'), grid on
title('Lid-driven cavity, Re = 100: mesh study')
legend([names, {'Ghia et al. (1982)'}], 'Location', 'southeast')
saveas(gcf, 'mesh_study.png')
