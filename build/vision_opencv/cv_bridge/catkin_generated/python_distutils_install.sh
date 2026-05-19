#!/bin/sh

if [ -n "$DESTDIR" ] ; then
    case $DESTDIR in
        /*) # ok
            ;;
        *)
            /bin/echo "DESTDIR argument must be absolute... "
            /bin/echo "otherwise python's distutils will bork things."
            exit 1
    esac
fi

echo_and_run() { echo "+ $@" ; "$@" ; }

echo_and_run cd "/home/nvidia/tod_kona_ws/src/vision_opencv/cv_bridge"

# ensure that Python install destination exists
echo_and_run mkdir -p "$DESTDIR/home/nvidia/tod_kona_ws/install/lib/python3/dist-packages"

# Note that PYTHONPATH is pulled from the environment to support installing
# into one location when some dependencies were installed in another
# location, #123.
echo_and_run /usr/bin/env \
    PYTHONPATH="/home/nvidia/tod_kona_ws/install/lib/python3/dist-packages:/home/nvidia/tod_kona_ws/build/lib/python3/dist-packages:$PYTHONPATH" \
    CATKIN_BINARY_DIR="/home/nvidia/tod_kona_ws/build" \
    "/usr/bin/python3" \
    "/home/nvidia/tod_kona_ws/src/vision_opencv/cv_bridge/setup.py" \
    egg_info --egg-base /home/nvidia/tod_kona_ws/build/vision_opencv/cv_bridge \
    build --build-base "/home/nvidia/tod_kona_ws/build/vision_opencv/cv_bridge" \
    install \
    --root="${DESTDIR-/}" \
    --install-layout=deb --prefix="/home/nvidia/tod_kona_ws/install" --install-scripts="/home/nvidia/tod_kona_ws/install/bin"
