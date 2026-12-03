function plotRobot(q)   %Plot robot function
    w = 1.5;
    h = 1.2;

    T = [cos(q(3)), -sin(q(3)), 0.0, q(1); ...
         sin(q(3)), cos(q(3)), 0.0, q(2); ...
         0.0, 0.0, 1.0, 0.0; ...
         0.0, 0.0, 0.0, 1.0];

    footPrint1 = T * [- w / 2.0; - h / 2.0; 0.0; 1.0];
    footPrint2 = T * [w / 2.0; - h / 2.0; 0.0; 1.0];
    footPrint3 = T * [w / 2.0; h / 2.0; 0.0; 1.0];
    footPrint4 = T * [- w / 2.0; h / 2.0; 0.0; 1.0];

    head1 = T * [0.3; - 0.3; 0.0; 1.0];
    head2 = T * [w / 2.0; 0.0; 0.0; 1.0];
    head3 = T * [0.3; 0.3; 0.0; 1.0];

    leftWheel1 = T * [- w / 4.0; h / 1.8; 0.0; 1.0];
    leftWheel2 = T * [w / 4.0; h / 1.8; 0.0; 1.0];
    leftWheel3 = T * [w / 4.0; h / 1.8 + 0.2; 0.0; 1.0];
    leftWheel4 = T * [- w / 4.0; h / 1.8 + 0.2; 0.0; 1.0];

    rightWheel1 = T * [- w / 4.0; - h / 1.8; 0.0; 1.0];
    rightWheel2 = T * [w / 4.0; - h / 1.8; 0.0; 1.0];
    rightWheel3 = T * [w / 4.0; - h / 1.8 - 0.2; 0.0; 1.0];
    rightWheel4 = T * [- w / 4.0; - h / 1.8 - 0.2; 0.0; 1.0];

    footPrint = [footPrint1, footPrint2, footPrint3, footPrint4];
    head = [head1, head2, head3];
    leftWheel = [leftWheel1, leftWheel2, leftWheel3, leftWheel4];
    rightWheel = [rightWheel1, rightWheel2, rightWheel3, rightWheel4];


    plot(polyshape(footPrint(1,:), footPrint(2,:)),'EdgeColor','k','FaceColor',[0 0.4470 0.7410],'FaceAlpha',0.8);
    hold on
    plot(polyshape(head(1,:), head(2,:)),'EdgeColor','k','FaceColor',[0.9290 0.6940 0.1250],'FaceAlpha',0.8);
    plot(polyshape(leftWheel(1,:), leftWheel(2,:)),'EdgeColor','k','FaceColor','k','FaceAlpha',1.0);
    plot(polyshape(rightWheel(1,:), rightWheel(2,:)),'EdgeColor','k','FaceColor','k','FaceAlpha',1.0);
    plot(q(1), q(2),'Or','MarkerEdgeColor','k','MarkerFaceColor','r','MarkerSize', 8);
    hold off
    grid on
    axis equal
    xlabel("X [m]")
    ylabel("Y [m]")
    xlim([-8.0, 8.0]);
    ylim([-8.0, 8.0]);
    drawnow
end