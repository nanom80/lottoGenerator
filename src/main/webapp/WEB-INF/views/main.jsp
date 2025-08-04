<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>로또 번호 생성기 (JSP)</title>
  <style>
    body { font-family: Arial, sans-serif; padding: 20px; }
    input[type=number] { width: 50px; }
    .lotto-set { margin: 10px 0; }
    .result { margin-top: 20px; }
  </style>
</head>
<body>

<h2>🎰 로또 번호 생성기 (JSP)</h2>

<!-- 몇 세트의 로또를 만들지 입력 -->
<label>몇 세트? 
  <input type="number" id="setCount" value="3" min="1" max="10">
</label>
<button id="generateBtn" type="button">로또 생성</button>

<!-- 만들어진 로또 번호를 보여주는 영역 -->
<div id="lottoArea"></div>

<h3>🎯 당첨 번호 입력 (6개)</h3>
<!-- 당첨 번호 6개를 입력하는 곳 -->
<div id="winInputs">
  <input type="number" class="winNum" min="1" max="45">
  <input type="number" class="winNum" min="1" max="45">
  <input type="number" class="winNum" min="1" max="45">
  <input type="number" class="winNum" min="1" max="45">
  <input type="number" class="winNum" min="1" max="45">
  <input type="number" class="winNum" min="1" max="45">
</div>
<br>
<!-- 결과 확인 버튼 -->
<button id="checkBtn" type="button">결과 확인</button>

<!-- 결과를 보여주는 영역 -->
<div class="result" id="resultArea"></div>

<!-- 자바스크립트 코드 시작 -->
<script>
// 생성된 로또 번호 세트를 저장할 배열
let lottoSets = [];

/**
 * 랜덤하게 6개의 로또 번호(1~45, 중복 없음)를 만들어 배열로 반환하는 함수
 */
function getRandomLottoNumbers() {
  const numbers = [];
  // 1부터 45까지 숫자를 배열에 넣음
  for (let i = 1; i <= 45; i++) {
    numbers.push(i);
  }
  // 배열을 섞는 알고리즘(Fisher–Yates shuffle)
  for (let i = numbers.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [numbers[i], numbers[j]] = [numbers[j], numbers[i]];
  }
  // 앞에서 6개만 잘라서 정렬 후 반환
  const result = numbers.slice(0, 6).sort((a, b) => a - b);
  // 콘솔에 결과 출력(디버깅용)
  console.log("getRandomLottoNumbers 결과:", result);
  return result;
}

/**
 * '로또 생성' 버튼을 눌렀을 때 실행되는 함수
 * 입력한 세트 수 만큼 로또 번호 세트를 생성하여 화면에 보여줌
 */
function generateLottoSets() {
  console.log("generateLottoSets 실행됨");
  // 입력값을 읽어와 숫자로 변환
  const count = parseInt(document.getElementById("setCount").value) || 3;
  console.log("setCount value:", count);
  const area = document.getElementById("lottoArea");
  area.innerHTML = ""; // 이전 결과 지우기
  lottoSets = [];      // 배열 초기화
  // count만큼 반복해서 로또 세트 생성
  for (let i = 0; i < count; i++) {
    const set = getRandomLottoNumbers(); // 랜덤 번호 6개 생성
    console.log(`생성된 ${i+1}번째 세트:`, set);
    lottoSets.push(set); // lottoSets에 저장
    // 생성된 번호를 화면에 추가
    area.innerHTML += '<div class="lotto-set">' + (i + 1) + '번: [' + set.join(', ') + ']</div>';
  }
  document.getElementById("resultArea").innerHTML = ""; // 결과 영역도 비움
}

/**
 * '결과 확인' 버튼을 눌렀을 때 실행되는 함수
 * 입력한 당첨번호와 각 로또 세트의 번호를 비교해 일치 개수와 등수를 화면에 표시
 */
function checkResults() {
  // 입력한 당첨 번호들을 배열로 읽어옴
  const winNums = Array.from(document.querySelectorAll('.winNum'))
    .map(input => parseInt(input.value))
    .filter(n => !isNaN(n));
  const resultArea = document.getElementById("resultArea");

  // 6개 모두 입력했는지 체크
  if (winNums.length !== 6) {
    resultArea.innerHTML = "❗당첨 번호 6개를 정확히 입력해주세요.";
    return;
  }
  // 중복 없이 6개인지 체크
  const uniqueWin = new Set(winNums);
  if (uniqueWin.size !== 6) {
    resultArea.innerHTML = "❗당첨 번호는 중복 없이 6개를 입력하세요.";
    return;
  }
  // 1~45 범위 체크
  for (let n of winNums) {
    if (n < 1 || n > 45) {
      resultArea.innerHTML = "❗번호는 1~45 사이여야 합니다.";
      return;
    }
  }
  // 로또 번호 생성된 게 없을 때 체크
  if (lottoSets.length === 0) {
    resultArea.innerHTML = "❗먼저 로또 번호를 생성하세요.";
    return;
  }
  const winSet = new Set(winNums); // 당첨 번호를 Set으로
  let resultHTML = "<h3>📊 결과</h3>";
  // 각 로또 세트별로 일치 개수와 등수 계산해서 출력
  for (let i = 0; i < lottoSets.length; i++) {
    const my = lottoSets[i];
    // 내 번호 중 당첨번호와 일치하는 개수 세기
    const match = my.filter(n => winSet.has(n)).length;
    // 일치 개수에 따라 등수 정하기
    let rank;
    if (match === 6) rank = "🥇 1등";
    else if (match === 5) rank = "🥈 2등";
    else if (match === 4) rank = "🥉 3등";
    else if (match === 3) rank = "4등";
    else if (match === 2) rank = "5등";
    else rank = "꽝";
    // 결과 문자열에 한 줄씩 추가
    resultHTML += (i + 1) + "번 세트: " + match + "개 일치 → <strong>" + rank + "</strong><br>";
  }
  // 결과를 화면에 출력
  resultArea.innerHTML = resultHTML;
}

// DOM이 다 만들어진 뒤에 이벤트 연결(초보자 실수 방지!)
document.addEventListener('DOMContentLoaded', function() {
  console.log("JS loaded!"); // 페이지가 다 로드됐을 때 로그
  // 버튼에 함수 연결
  document.getElementById("generateBtn").onclick = generateLottoSets;
  document.getElementById("checkBtn").onclick = checkResults;
});
</script>
</body>
</html>