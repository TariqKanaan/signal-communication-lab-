function save_figure(f, name)
% Save a figure as a PNG file in the figures folder and close it.
    set(f, 'position', [100 100 800 800], 'paperpositionmode', 'auto');
    print(f, fullfile('figures', [name '.png']), '-dpng', '-r110');
    close(f);
end
