
<script setup lang="ts">
import { ref } from 'vue';
import Login from './views/Login.vue';
import Exam from './views/Exam.vue';
import Result from './views/Result.vue';

const currentStep = ref<'login' | 'exam' | 'result'>('login');
const candidate = ref<any>(null);
const finalScore = ref(0);

const handleLoginSuccess = (data: any) => {
  candidate.value = data;
  currentStep.value = 'exam';
};

const handleExamFinished = (score: number) => {
  finalScore.value = score;
  currentStep.value = 'result';
};

const handleRestart = () => {
  candidate.value = null;
  finalScore.value = 0;
  currentStep.value = 'login';
};
</script>

<template>
  <div class="font-sans antialiased text-gray-900">
    <Login v-if="currentStep === 'login'" @login-success="handleLoginSuccess" />
    <Exam v-if="currentStep === 'exam'" :candidate="candidate" @exam-finished="handleExamFinished" />
    <Result v-if="currentStep === 'result'" :score="finalScore" @restart="handleRestart" />
  </div>
</template>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap');

:root {
  font-family: 'Inter', sans-serif;
}

body {
  margin: 0;
}
</style>
