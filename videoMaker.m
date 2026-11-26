% Video Maker
% Combines individual frames into an animation at a set frame rate.
% Ayaaz Yasin - May 15, 2026
clear; clc; close all;

% --- Settings ---------------------------------------------------------
inputDir   = '/frames/';        % folder containing the PNG frames
filePrefix = 'frame';           % must match the prefix used when extracting
outputFile = './animation.mp4'; % name of the MP4 to create
frameRate  = 40;                % playback frames per second
quality    = 100;               % 0-100, higher = better quality / bigger file
skip       = 0;                 % frames to skip between written frames (0 = write every frame, 2 = write every 3rd)
% ----------------------------------------------------------------------

% Find all matching PNG frames and sort them by name
% (zero-padded names sort correctly, so frame_000001 comes before frame_000010)
files = dir(fullfile(inputDir, sprintf('%s*.png', filePrefix)));
if isempty(files)
    error('No frames found in "%s" matching "%s*.png".', inputDir, filePrefix);
end
[~, order] = sort({files.name});
files = files(order);

% Set up the video writer
v = VideoWriter(outputFile, 'MPEG-4');
v.FrameRate = frameRate;
v.Quality   = quality;
open(v);

% Read each frame and write it to the video, skipping 'skip' frames between writes
step = skip + 1;
nWritten = 0;
for k = 1:step:numel(files)
    fname = fullfile(inputDir, files(k).name);
    frame = imread(fname);
    frame = imresize(frame,1);
    writeVideo(v, frame);
    nWritten = nWritten + 1;
end
close(v);
fprintf('Done. Wrote %d of %d frames to "%s" at %d fps.\n', ...
    nWritten, numel(files), outputFile, frameRate);