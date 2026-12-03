# Industrial-Robotics-MATLAB-Simulations
MATLAB robotics projects for a UR5 manipulator and differential-drive mobile robot. Polynomial trajectory planning, RRT, Bi-RRT with smoothing and obstacle avoidance, plus circular path following via Input-Output State Feedback Linearization (IO-SFL).
# MATLAB-Robotics-Manipulator-Mobile-Robot / Progetti Robotica MATLAB

[English Version](#english-version) | [Versione Italiana](#versione-italiana)

---

<a name="english-version"></a>
## English Version

# MATLAB Robotics Projects: UR5 Manipulator and Mobile Robot Path Following

Repository containing the MATLAB robotics projects from the **Industrial and Collaborative Robotics** course (Master's Degree in Digital Automation Engineering).

* **Candidate:** Antonio Iodice (Student ID: 213260)
* **Academic Year:** 2025/2026

### Project 1: Kinematic Manipulator (UR5)
Motion planning in joint space and obstacle avoidance for a 6-DOF UR5 manipulator:
* **Polynomial Trajectories (No Obstacles):** Comparison between cubic polynomials and 5th-order polynomials to eliminate joint acceleration discontinuities and reduce mechanical stress.
* **Obstacle Avoidance (RRT and Bi-RRT + Smoothing):** Path planning in a workspace with two static spherical obstacles using `manipulatorRRT`, `plannerBiRRT`, corner-cutting (`cornecut`), interpolation, and trapezoidal velocity profiles (`trapveltraj`) to ensure smooth joint motion.

### Project 2: Mobile Robot Path Following
Control design for a non-holonomic differential-drive mobile robot tracking a circular trajectory in the Cartesian plane:
* **Kinematic Modeling and IO-SFL:** Input-Output State Feedback Linearization around an offset control point to linearize the system kinematics.
* **Control Law and Simulation:** Computation of linear and angular velocity commands as well as left and right wheel angular velocities over a 10-second simulation.

### Repository Structure
```text
├── docs/                # Project report (PDF)
├── scripts/             # MATLAB scripts for manipulator and mobile robot simulations
└── README.md            # Project documentation
