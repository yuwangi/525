
<script setup lang="ts">
import { ref, onMounted, computed, onUnmounted } from 'vue';
import { Send, Clock, BookOpen, ChevronRight, ChevronLeft, HelpCircle, CheckCircle2 } from 'lucide-vue-next';
import { getQuestions, submitExam } from '../api';
import CustomAlert from '../components/CustomAlert.vue';

const props = defineProps<{
  candidate: any;
}>();

const emit = defineEmits(['exam-finished']);

const questions = ref<any[]>([]);
const answers = ref<Record<number, any>>({});
const loading = ref(true);
const submitting = ref(false);
const currentIndex = ref(0);
const timeLeft = ref(3600); // 60 minutes in seconds

let timer: any = null;

const alert = ref({
  show: false,
  type: 'success' as any,
  title: '',
  message: ''
});

const showAlert = (type: string, title: string, message: string) => {
  alert.value = { show: true, type, title, message };
};

const formatTime = (seconds: number) => {
  const m = Math.floor(seconds / 60);
  const s = seconds % 60;
  return `${m.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
};

onMounted(async () => {
  try {
    const res = await getQuestions();
    questions.value = res.data.map((q: any) => ({
      ...q,
      options: JSON.parse(q.options)
    }));
    
    timer = setInterval(() => {
      if (timeLeft.value > 0) {
        timeLeft.value--;
      } else {
        handleSubmit();
      }
    }, 1000);
  } catch (err) {
    showAlert('error', '加载错误', '无法获取题目列表');
  } finally {
    loading.value = false;
  }
});

onUnmounted(() => {
  if (timer) clearInterval(timer);
});

const currentQuestion = computed(() => questions.value[currentIndex.value]);

const handleOptionToggle = (questionId: number, option: string, type: string) => {
  if (type === 'SINGLE') {
    answers.value[questionId] = option;
  } else {
    if (!answers.value[questionId]) {
      answers.value[questionId] = [];
    }
    const current = answers.value[questionId] as string[];
    const index = current.indexOf(option);
    if (index > -1) {
      current.splice(index, 1);
    } else {
      current.push(option);
    }
  }
};

const isQuestionAnswered = (id: number) => {
  const ans = answers.value[id];
  if (!ans) return false;
  if (Array.isArray(ans)) return ans.length > 0;
  return true;
};

const handleSubmit = async () => {
  const unansweredCount = questions.value.filter(q => !isQuestionAnswered(q.id)).length;
  if (unansweredCount > 0) {
    showAlert('warning', '试卷未完成', `还有 ${unansweredCount} 道题未答，请完成所有题目`);
    return;
  }

  submitting.value = true;
  try {
    const formattedAnswers: Record<number, string> = {};
    for (const id in answers.value) {
      const ans = answers.value[id];
      if (Array.isArray(ans)) {
        formattedAnswers[id] = ans.sort().join(',');
      } else {
        formattedAnswers[id] = ans;
      }
    }

    const res = await submitExam({
      candidateId: props.candidate.id,
      answers: formattedAnswers
    });

    showAlert('success', '提交成功', `得分: ${res.data.score}`);
    setTimeout(() => {
      emit('exam-finished', res.data.score);
    }, 1500);
  } catch (err) {
    showAlert('error', '提交失败', '提交过程中出现错误');
  } finally {
    submitting.value = false;
  }
};
</script>

<template>
  <div class="min-h-screen bg-[#f8fbff] flex flex-col">
    <!-- Premium Header -->
    <header class="h-20 bg-white border-b border-gray-100 flex items-center px-8 sticky top-0 z-40 shadow-sm backdrop-blur-md bg-white/90">
      <div class="max-w-7xl mx-auto w-full flex items-center justify-between">
        <div class="flex items-center space-x-6">
          <div class="flex items-center space-x-3 pr-6 border-r border-gray-100">
             <div class="w-10 h-10 bg-primary-600 rounded-xl flex items-center justify-center shadow-lg shadow-primary-200">
                <BookOpen class="text-white w-6 h-6" />
             </div>
             <div>
                <h1 class="text-lg font-bold text-gray-900 leading-tight">在线考试系统</h1>
                <p class="text-[10px] text-gray-400 font-bold uppercase tracking-widest leading-none">Smart Assessment V2.0</p>
             </div>
          </div>
          <div class="hidden sm:flex items-center space-x-4">
             <div class="flex flex-col">
                <span class="text-[10px] text-gray-400 font-bold uppercase">考生</span>
                <span class="text-sm font-bold text-gray-700">{{ candidate.name }}</span>
             </div>
             <div class="flex flex-col border-l border-gray-100 pl-4">
                <span class="text-[10px] text-gray-400 font-bold uppercase">考号</span>
                <span class="text-sm font-bold text-gray-700 tracking-wider">{{ candidate.ticketNumber }}</span>
             </div>
          </div>
        </div>

        <div class="flex items-center space-x-6">
           <div class="flex items-center bg-gray-50 border border-gray-100 px-4 py-2 rounded-2xl">
              <Clock class="w-4 h-4 text-primary-600 mr-3" />
              <span class="text-xl font-black text-gray-800 tabular-nums">{{ formatTime(timeLeft) }}</span>
           </div>
           <button 
             @click="handleSubmit"
             :disabled="submitting"
             class="bg-gray-900 hover:bg-black text-white px-8 py-3 rounded-2xl font-bold flex items-center transition-all shadow-xl shadow-gray-200 disabled:opacity-50 hover:-translate-y-0.5"
           >
             <Send class="w-4 h-4 mr-2" />
             {{ submitting ? '提交中' : '交卷' }}
           </button>
        </div>
      </div>
    </header>

    <main class="flex-grow flex max-w-7xl mx-auto w-full p-8 gap-8">
      <!-- Side Navigation -->
      <aside class="hidden lg:block w-80 flex-shrink-0">
        <div class="bg-white rounded-3xl p-6 border border-gray-100 sticky top-28 shadow-sm">
          <h3 class="text-sm font-bold text-gray-400 uppercase tracking-widest mb-6 px-2">题目导航</h3>
          <div class="grid grid-cols-5 gap-3">
             <button 
               v-for="(q, idx) in questions" 
               :key="q.id"
               @click="currentIndex = idx"
               class="w-11 h-11 rounded-xl flex items-center justify-center text-sm font-bold transition-all relative border"
               :class="[
                 currentIndex === idx ? 'bg-primary-600 text-white border-primary-600 shadow-lg shadow-primary-100' : 
                 (isQuestionAnswered(q.id) ? 'bg-primary-50 text-primary-600 border-primary-100' : 'bg-white text-gray-400 border-gray-100 hover:border-gray-300')
               ]"
             >
               {{ idx + 1 }}
               <div v-if="isQuestionAnswered(q.id) && currentIndex !== idx" class="absolute -top-1 -right-1 w-3 h-3 bg-green-500 rounded-full border-2 border-white"></div>
             </button>
          </div>
          
          <div class="mt-10 p-4 bg-primary-50 rounded-2xl border border-primary-100">
             <div class="flex items-center text-primary-700 mb-2">
                <HelpCircle class="w-4 h-4 mr-2" />
                <span class="text-xs font-bold">考试进度</span>
             </div>
             <div class="w-full bg-primary-200 h-2 rounded-full overflow-hidden">
                <div 
                  class="bg-primary-600 h-full transition-all duration-500"
                  :style="{ width: `${(questions.filter(q => isQuestionAnswered(q.id)).length / (questions.length || 1)) * 100}%` }"
                ></div>
             </div>
             <p class="text-[10px] text-primary-600/70 mt-2 font-medium">已完成 {{ questions.filter(q => isQuestionAnswered(q.id)).length }} / {{ questions.length }} 题</p>
          </div>
        </div>
      </aside>

      <!-- Content Section -->
      <div v-if="loading" class="flex-grow flex items-center justify-center py-20">
         <div class="loading-spinner"></div>
      </div>

      <div v-else-if="currentQuestion" class="flex-grow flex flex-col items-center">
        <div class="w-full max-w-2xl bg-white rounded-[40px] p-12 border border-gray-100 shadow-sm relative overflow-hidden transition-all duration-300">
          <!-- Decor -->
          <div class="absolute top-0 right-0 w-32 h-32 bg-primary-50 rounded-bl-[100px] -z-0 opacity-50"></div>
          
          <div class="relative z-10">
            <div class="flex items-center mb-8">
              <span class="text-6xl font-black text-primary-100 absolute -left-4 -top-6 opacity-40 select-none">{{ currentIndex + 1 }}</span>
              <div class="flex flex-col ml-8">
                <div class="flex items-center space-x-2 mb-2">
                   <span class="px-3 py-1 bg-primary-50 text-primary-600 rounded-lg text-[10px] font-black uppercase tracking-wider">
                     {{ currentQuestion.type === 'SINGLE' ? '单项选择题' : '多项选择题' }}
                   </span>
                   <span class="text-xs text-gray-300 font-bold">/</span>
                   <span class="text-xs text-gray-400 font-bold">分值: {{ currentQuestion.score }}分</span>
                </div>
                <h2 class="text-2xl font-bold text-gray-900 leading-relaxed">{{ currentQuestion.content }}</h2>
              </div>
            </div>

            <div class="space-y-4">
              <button 
                v-for="opt in currentQuestion.options" 
                :key="opt"
                @click="handleOptionToggle(currentQuestion.id, opt, currentQuestion.type)"
                class="w-full text-left p-6 rounded-3xl border-2 transition-all duration-300 group flex items-center relative overflow-hidden"
                :class="[
                  currentQuestion.type === 'SINGLE' 
                    ? (answers[currentQuestion.id] === opt ? 'border-primary-600 bg-primary-50/30' : 'border-gray-100 bg-white hover:border-primary-200 hover:bg-gray-50/50')
                    : (answers[currentQuestion.id]?.includes(opt) ? 'border-primary-600 bg-primary-50/30' : 'border-gray-100 bg-white hover:border-primary-200 hover:bg-gray-50/50')
                ]"
              >
                <!-- Selection State -->
                <div class="w-6 h-6 rounded-lg border-2 flex-shrink-0 mr-6 flex items-center justify-center transition-all duration-300"
                  :class="[
                    currentQuestion.type === 'SINGLE' 
                      ? (answers[currentQuestion.id] === opt ? 'bg-primary-600 border-primary-600 rotate-0 scale-100' : 'bg-transparent border-gray-200 rotate-45 scale-90')
                      : (answers[currentQuestion.id]?.includes(opt) ? 'bg-primary-600 border-primary-600 rotate-0 scale-100' : 'bg-transparent border-gray-200 rotate-45 scale-90')
                  ]"
                >
                  <CheckCircle2 v-if="(currentQuestion.type === 'SINGLE' && answers[currentQuestion.id] === opt) || (currentQuestion.type === 'MULTIPLE' && answers[currentQuestion.id]?.includes(opt))" class="w-4 h-4 text-white" />
                </div>
                <span class="text-lg font-bold text-gray-700 transition-colors duration-300" :class="[
                  currentQuestion.type === 'SINGLE' 
                    ? (answers[currentQuestion.id] === opt ? 'text-primary-700' : 'text-gray-500 group-hover:text-gray-900')
                    : (answers[currentQuestion.id]?.includes(opt) ? 'text-primary-700' : 'text-gray-500 group-hover:text-gray-900')
                ]">{{ opt }}</span>
              </button>
            </div>
          </div>
        </div>

        <!-- Navigation Buttons -->
        <div class="mt-12 flex items-center space-x-10">
           <button 
             @click="currentIndex--" 
             :disabled="currentIndex === 0"
             class="p-4 rounded-3xl bg-white border border-gray-100 text-gray-400 hover:text-primary-600 hover:bg-primary-50 disabled:opacity-30 disabled:hover:bg-white transition-all shadow-sm"
           >
             <ChevronLeft class="w-6 h-6" />
           </button>
           
           <div class="flex items-center space-x-2">
              <div v-for="(_, i) in questions" :key="i" class="w-2 h-2 rounded-full transition-all duration-500" :class="currentIndex === i ? 'w-8 bg-primary-600' : 'bg-gray-200'"></div>
           </div>

           <button 
             @click="currentIndex++" 
             :disabled="currentIndex === questions.length - 1"
             class="p-4 rounded-3xl bg-white border border-gray-100 text-gray-400 hover:text-primary-600 hover:bg-primary-50 disabled:opacity-30 disabled:hover:bg-white transition-all shadow-sm"
           >
             <ChevronRight class="w-6 h-6" />
           </button>
        </div>
      </div>
    </main>

    <CustomAlert 
      v-if="alert.show"
      :show="alert.show"
      :type="alert.type"
      :title="alert.title"
      :message="alert.message"
      @close="alert.show = false"
    />
  </div>
</template>

<style scoped>
.loading-spinner {
  width: 50px;
  height: 50px;
  border: 5px solid #f0f0f0;
  border-top-color: #0ea5e9;
  border-radius: 50%;
  animation: spin 1s infinite linear;
}

@keyframes spin {
  to { transform: rotate(360deg); }
}
</style>
