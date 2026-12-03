# Industrial-Robotics-MATLAB-Simulations
MATLAB robotics projects for a UR5 manipulator and differential-drive mobile robot. Polynomial trajectory planning, RRT, Bi-RRT with smoothing and obstacle avoidance, plus circular path following via Input-Output State Feedback Linearization (IO-SFL).
# Industrial-and-Collaborative-Robotics / Robotica Industriale e Collaborativa

[English Version](#english-version) | [Versione Italiana](#versione-italiana)

---

<a name="english-version"></a>
## English Version

# Industrial and Collaborative Robotics: UR5 Manipulator, Mobile Robot, and ABB RobotStudio

Repository containing the projects from the **Industrial and Collaborative Robotics** course (Master's Degree in Digital Automation Engineering).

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

### Project 3: ABB RobotStudio Collaborative Cell
Development of a robotic cell using an IRB 1600 manipulator to reconfigure six 4x4x4 cm boxes between two tables separated by a barrier, with continuous cycling and collaborative safety:
* **Pick and Place Operation:** Workspace and reference frame setup, modular trajectory generation, and integration of a sensorized gripper.
* **Speed and Separation Monitoring (SSM):** Implementation of Red and Yellow safety zones, a virtual operator moving along a spline path (`MoveAlongCurve`), dynamic speed reduction to 0.2 m/s in the Yellow Zone, and emergency stop in the Red Zone.

### Repository Structure
```text
├── docs/                # Project report (PDF)
├── scripts/             # MATLAB scripts for manipulator and mobile robot simulations
├── robotstudio/         # ABB RobotStudio project files and RAPID routines
└── README.md            # Project documentation
