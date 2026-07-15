#!/usr/bin/env python3
"""
Inverse Perspective Mapping (IPM) for ground-plane position estimation.

Assumes a flat ground plane and a camera with known intrinsics + mounting pose.

Vehicle frame convention:  X = forward, Y = left, Z = up
Camera frame convention:   X = right,  Y = down, Z = forward (OpenCV)

IPM math (pitch-only, no roll, small yaw via post-rotation):

For a pixel (u, v) with undistortion applied, and camera parameters
  fx, fy, cx, cy, h (height), alpha (pitch down positive):

  X = h * (fy*cos(a) + (v-cy)*sin(a)) / ((v-cy)*cos(a) - fy*sin(a))
  Y = -(u-cx)/fx * (cos(a)*X - sin(a)*h)

Horizon line: v_horizon = cy + fy * tan(a)
Points at or above the horizon return (nan, nan).
"""

import math
import numpy as np
import cv2


class IPM:
    def __init__(self, K, dist_coeffs, height_m, pitch_deg,
                 yaw_deg=0.0, roll_deg=0.0):
        """
        Args:
            K:           3x3 camera intrinsic matrix (list or ndarray)
            dist_coeffs: distortion coefficients [k1,k2,p1,p2,k3] (list or ndarray)
            height_m:    camera height above flat ground (meters)
            pitch_deg:   downward tilt angle (degrees, positive = looking down)
            yaw_deg:     horizontal offset from vehicle forward (degrees)
            roll_deg:    rotation around optical axis (degrees, usually 0)
        """
        self.K = np.array(K, dtype=np.float64).reshape(3, 3)
        self.D = np.array(dist_coeffs, dtype=np.float64).flatten()
        self.h = float(height_m)
        self.alpha = math.radians(pitch_deg)
        self.yaw   = math.radians(yaw_deg)

        self.fx = self.K[0, 0]
        self.fy = self.K[1, 1]
        self.cx = self.K[0, 2]
        self.cy = self.K[1, 2]

        # v-coordinate of the horizon line in the undistorted image
        self.v_horizon = self.cy + self.fy * math.tan(self.alpha)

    # ------------------------------------------------------------------
    def pixel_to_ground(self, u: float, v: float):
        """
        Map image pixel to vehicle-frame ground coordinates.

        Args:
            u, v: pixel coordinates (bottom-center of bounding box recommended)
        Returns:
            (world_x, world_y, dist) in meters, or (nan, nan, nan) if the
            pixel is at/above the horizon or results in a negative distance.
        """
        _nan = (float('nan'), float('nan'), float('nan'))

        # Quick horizon check before expensive undistort
        if v <= self.v_horizon + 1.0:
            return _nan

        # Undistort pixel
        pt = np.array([[[u, v]]], dtype=np.float64)
        pt_u = cv2.undistortPoints(pt, self.K, self.D, P=self.K)
        u_u = float(pt_u[0, 0, 0])
        v_u = float(pt_u[0, 0, 1])

        ca = math.cos(self.alpha)
        sa = math.sin(self.alpha)

        denom = (v_u - self.cy) * ca - self.fy * sa
        if denom < 1e-9:
            return _nan

        X = self.h * (self.fy * ca + (v_u - self.cy) * sa) / denom
        if X <= 0.0:
            return _nan

        Y = -(u_u - self.cx) / self.fx * (ca * X - sa * self.h)

        # Apply yaw correction (camera not pointing exactly forward)
        if abs(self.yaw) > 1e-6:
            X, Y = (X * math.cos(self.yaw) - Y * math.sin(self.yaw),
                    X * math.sin(self.yaw) + Y * math.cos(self.yaw))

        dist = math.sqrt(X * X + Y * Y)
        return float(X), float(Y), float(dist)

    # ------------------------------------------------------------------
    @classmethod
    def from_yaml(cls, path: str):
        """Load IPM from a camera_calib.yaml file."""
        import yaml
        with open(path) as f:
            cfg = yaml.safe_load(f)

        K = cfg['camera_matrix']['data']
        D = cfg['distortion_coefficients']['data']
        ext = cfg['extrinsics']
        return cls(
            K=K,
            dist_coeffs=D,
            height_m=ext['height_m'],
            pitch_deg=ext['pitch_deg'],
            yaw_deg=ext.get('yaw_deg', 0.0),
            roll_deg=ext.get('roll_deg', 0.0),
        )
