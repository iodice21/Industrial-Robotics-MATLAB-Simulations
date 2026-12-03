function newPath = cornercut(Path, sv)
    waypoints = Path.States;
    nway = size(waypoints,1);
    nway_old = nway+1;
    while nway_old > nway
        way_new = waypoints;
        for i=1:3:nway-2
           if sv.isMotionValid(waypoints(i,:),waypoints(i+2,:))
                for j = 1:size(way_new,1)
                    if norm(way_new(j,:) - waypoints(i+1,:)) == 0
                        way_new(j,:) = [];
                        break;
                    end
               end
            end
        end
        nway_old = nway;
        nway = size(way_new,1);
        waypoints = way_new;
    end
    newPath = navPath(sv.StateSpace, waypoints);
end