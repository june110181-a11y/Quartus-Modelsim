# Delay_Simulation

## 목적
- Modelsim Simulation에서 Delay를 측정한다.
- Delay 측정 후 TimeQuest와 비교한다.

## 사용 방법

### Quartus Setting

Assignment - Setting 클릭

<p align="center">
  <img src="./img/0_Assignment_Setting.png" height="200">
</p>

Simulation - `More EDA Netlist Writer Settings...` 클릭
<p align="center">
  <img src="./img/1_Simulation_Set1.png" width="60%">
</p>

*Generate third-party EDA tool command script for gate-level simulation*이 Off 상태이어야 한다.
<p align="center">
  <img src="./img/1_Simulation_Set2.png" width="60%">
</p>

### Modelsim 접근

Tool - Run Simulation Tool - Gate Level Simulation... 클릭
<p align="center">
  <img src="./img/2_Simulation_access1.png" width="60%">
</p>

Worst Delay를 측정할 때는 `Slow Model`을 선택
Best Delay를 측정할 때는 `Fast Model`을 선택
<p align="center">
  <img src="./img/2_Simulation_access2.png" width="60%">
</p>



### ModelSim 게이트 타이밍 시뮬레이션 명령

작업 디렉터리:

```text
C:/altera/13.0sp1/work/simulation/modelsim
```

`transcript`에 아래와 같은 명령어를 준다.
#### Slow 모델 + 기존 테스트벤치

```tcl
quit -sim
cd C:/altera/13.0sp1/work/simulation/modelsim
vdel -lib gate_work -all
vlib gate_work
vmap work gate_work
vlog -vlog01compat -work work +incdir+. NAND2-TEST.vo
vlog -work work C:/altera/13.0sp1/work/CH2_AND2_TB.V
vsim -voptargs=+acc -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L cycloneii_ver work.TestBench
add wave -radix binary sim:/TestBench/A sim:/TestBench/B sim:/TestBench/X
run 600 ns
```

#### Fast 모델 + 기존 테스트벤치

`CH2_AND2.vo` 대신 `CH2_AND2_fast.vo`만 컴파일하면 된다.

```tcl
quit -sim
cd C:/altera/13.0sp1/work/simulation/modelsim
vdel -lib gate_work -all
vlib gate_work
vmap work gate_work
vlog -vlog01compat -work work +incdir+. NAND2-TEST_fast.vo
vlog -work work C:/altera/13.0sp1/work/CH2_AND2_TB.V
vsim -voptargs=+acc -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L cycloneii_ver work.TestBench
add wave -radix binary sim:/TestBench/A sim:/TestBench/B sim:/TestBench/X
run 600 ns
```

*주의점*: 주소, 파일명, TestBench 파일명과 모듈명, 변수 주의

### Delay 측정 및 검증
- 아래 예제는 AND Gate이다.
이상적으로는 B = 1이 되는 순간 F가 1이 되어야 하는데 Delay가 생김.
이 Delay time을 측정한다.

#### Slow Model Simulation
<p align="center">
  <img src="./img/3_Slow_Simulation1.png" width="60%">
  <img src="./img/3_Slow_Simulation2.png" width="60%">
</p>

Slow Model의 B to F의 Delay time은 *15.757ns*이다.

#### Fast Model Simulation
<p align="center">
  <img src="./img/4_Fast_Simul1.png" width="60%">
  <img src="./img/4_Fast_Simul2.png" width="60%">
</p>

Fast Model의 B to F의 Delay time은 *6.848ns*이다.

#### Slow Model Table
<p align="center">
  <img src="./img/5_Slow_Table.png" width="60%">
</p>

#### Fast Model Table
<p align="center">
  <img src="./img/5_Fast_Table.png" width="60%">
</p>

##### Table과 Simulation의 결과가 일치
