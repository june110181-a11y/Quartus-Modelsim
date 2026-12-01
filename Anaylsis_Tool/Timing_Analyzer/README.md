# TimeQuest Timing Analyzer

## 목적
- Data 이동시 Delay를 측정하고 제어한다.
- Data 이동 경로를 FPGA 보드에서 볼 수 있다.

## 사용 방법

### Chip Planner 

#### Path를 그림으로 본다.

1. 입출력 Delay에 대한 Worst/Best Delay를 확인한다.

<table>
  <tr>
    <th width="50%">Worst Delay</th>
    <th width="50%">Best Delay</th>
  </tr>
  <tr>
    <td align="center">
      <img src="./img/1_worst_delay.png" width="100%">
    </td>
    <td align="center">
      <img src="./img/2_best_delay.png" width="100%">
    </td>
  </tr>
</table>

2. TimeQuest Timing Analyzer 실행

실행 위치
<p align="center">
  <img src="./img/Analyzer_start.png" width="50%">
</p>


실행 시 화면
<p align="center">
  <img src="./img/Analyzer_Screen.png" width="70%">
</p>

3. Report Path 선택

4. Report Path Setting
    
<p align="center">
  <img src="./img/3_report_path_img.png" width="50%">
</p>

<table>
  <tr>
    <th width="50%">From Set</th>
    <th width="50%">Through Set</th>
  </tr>
  <tr>
    <td align="center">
      <img src="./img/4_from_set.png" width="100%">
    </td>
    <td align="center">
      <img src="./img/5_through_set.png" width="100%">
    </td>   
  </tr>
</table>

Report Path Setting이 완료된 화면
<p align="center">
  <img src="./img/6_Report_Path_result.png" width="50%">
</p>

5. `Report Path` 선택

현재 화면은 입력 I[2]부터 출력 Z까지의 Path Delay 확인

6. `Locate Path...` 선택
   
<p align="center">
  <img src="./img/Path_set_result.png" width="50%">
</p>

7. `Chip Planner` 선택
<p align="center">
  <img src="./img/Chip_planner_select.png" width="30%">
</p>


I[2] Path
<p align="center">
  <img src="./img/8_chip_planner_I2.png" width="70%">
</p>

I[11] Path
<p align="center">
  <img src="./img/9_chip_planner_I11.png" width="70%">
</p>

I[11] Path 확대
<p align="center">
  <img src="./img/10_I11_enlarge.png" width="70%">
</p>

### SDC Setting

#### 원하는 Delay의 최소/최대를 설정하여 FPGA에서 Path 설정
##### 1. `TimeQuest Timing Analyzer Wizard...` 선택
<p align="center">
  <img src="./img/1_Anaylzer_Wizard.png" width="70%">
</p>

##### 2-1. Intro/Clock/tsu/th/tco setting

<table>
  <tr>
    <th width="25%">Intro</th>
    <th width="25%">Clock</th>
    <th width="25%">tsu/th</th>
    <th width="25%">tco</th>
  </tr>
  <tr>
    <td align="center">
      <img src="./img/11_TimeQuest_Wizard1.png" width="100%">
    </td>
    <td align="center">
      <img src="./img/11_TimeQuest_Wizard2.png" width="100%">
    </td>  
    <td align="center">
      <img src="./img/11_TimeQuest_Wizard3.png" width="100%">
    </td>  
    <td align="center">
      <img src="./img/11_TimeQuest_Wizard4.png" width="100%">
    </td>  
  </tr>
</table>

##### 2-2. tpd setting
입력과 출력을 설정하고 최대/최소 Delay 시간을 설정한다.
<p align="center">
  <img src="./img/12_tpd_set.png" width="70%">
</p>

SDC 설정을 마치고 다시 `Compile` 하고 Delay를 확인한다.

<table>
  <tr>
    <th width="50%">SDC Worst Delay</th>
    <th width="50%">SDC Best Delay</th>
  </tr>
  <tr>
    <td align="center">
      <img src="./img/13_update_Delay_Worst.png" width="100%">
    </td>
    <td align="center">
      <img src="./img/13_update_Delay_Best.png" width="100%">
    </td>
  </tr>
</table>

지정한 Delay time 사이로 Path가 설정되었다.
<p align="center">
  <img src="./img/14_Timing_Summary.png" width="70%">
</p>
하지만 *Slack*에서 충분한 **Margin**이 부족하다.

`.sdc` 파일을 열어 max_delay와 min_delay를 조절한다.
<p align="center">
  <img src="./img/15_SDC_file.png" width="70%">
</p>

*Slack*에서 **Margin**이 충분하여 Error가 없다.
<p align="center">
  <img src="./img/16_Upadate_Timing_Summary.png" width="70%">
</p>


