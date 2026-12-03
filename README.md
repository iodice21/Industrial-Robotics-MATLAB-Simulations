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

<a name="versione-italiana"></a>

# Robotica Industriale e Collaborativa: Manipolatore UR5, Robot Mobile e ABB RobotStudio

Repository relativa ai progetti del corso di **Industrial and Collaborative Robotics** (Laurea Magistrale in Digital Automation Engineering).

## Progetto 1: Manipolatore Cinematico (UR5)
Pianificazione del moto nello spazio dei giunti ed evitamento ostacoli per un manipolatore UR5 a 6 gradi di libertà:
* **Traiettorie Polinomiali (Senza Ostacoli):** Confronto tra polinomi cubici e polinomi del quinto ordine per eliminare le discontinuità nell'accelerazione dei giunti e ridurre lo stress meccanico.
* **Evitamento Ostacoli (RRT e Bi-RRT + Smoothing):** Pianificazione del percorso in presenza di due ostacoli sferici statici tramite `manipulatorRRT`, `plannerBiRRT`, `cornecut`, interpolazione e profili di velocità trapezoidali (`trapveltraj`) per ottenere un moto regolare.

## Progetto 2: Inseguimento Traiettoria di un Robot Mobile
Progettazione del controllo per un robot mobile a trazione differenziale con vincoli non olonomi incaricato di seguire una traiettoria circolare nel piano cartesiano:
* **Modellazione Cinematica e IO-SFL:** Linearizzazione con feedback di stato ingresso-uscita (Input-Output State Feedback Linearization) riferita a un punto di controllo traslato per linearizzare la cinematica del sistema.
* **Legge di Controllo e Simulazione:** Calcolo dei comandi di velocità lineare e angolare e delle velocità angolari delle ruote sinistra e destra su una simulazione di 10 secondi.

## Progetto 3: Cella Collaborativa in ABB RobotStudio
Sviluppo di una cella robotica con manipolatore IRB 1600 per riconfigurare sei scatole 4x4x4 cm tra due banchi separati da una barriera, con ciclo continuo e sicurezza collaborativa:
* **Operazione di Pick and Place:** Impostazione dell'ambiente e dei sistemi di riferimento, generazione modulare del percorso e integrazione di una pinza sensorizzata.
* **Speed and Separation Monitoring (SSM):** Implementazione delle zone di sicurezza Rossa e Gialla, operatore virtuale lungo una traiettoria spline (`MoveAlongCurve`), riduzione dinamica della velocità a 0.2 m/s nella Yellow Zone e arresto di emergenza nella Red Zone.

### Repository Structure
```text
├── docs/                # Project report (PDF)
├── scripts/             # MATLAB scripts for manipulator and mobile robot simulations
├── robotstudio/         # ABB RobotStudio project files and RAPID routines
└── README.md            # Project documentation
