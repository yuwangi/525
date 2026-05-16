<script setup lang="ts">
import { ref } from 'vue';
import { GraduationCap, ArrowRight } from 'lucide-vue-next';
import CustomAlert from '../components/CustomAlert.vue';
import { login as loginApi } from '../api';

const emit = defineEmits(['login-success']);

const name = ref('');
const ticketNumber = ref('');
const loading = ref(false);

// Alert state
const alert = ref({
  show: false,
  type: 'error' as any,
  title: '',
  message: ''
});

const showAlert = (type: string, title: string, message: string) => {
  alert.value = { show: true, type, title, message };
};

const handleLogin = async () => {
  if (!name.value || !ticketNumber.value) {
    showAlert('warning', '输入项为空', '请输入姓名和准考证号');
    return;
  }

  // Business rule: 10 digit validation
  if (ticketNumber.value.length !== 10 || !/^\d{10}$/.test(ticketNumber.value)) {
    showAlert('error', '格式错误', '准考证号格式不正确 (必须是10位数字)');
    return;
  }

  loading.value = true;
  try {
    const res = await loginApi({ name: name.value, ticketNumber: ticketNumber.value });
    emit('login-success', res.data);
  } catch (err: any) {
    showAlert('error', '登录失败', err.response?.data?.message || '网络或服务器错误');
  } finally {
    loading.value = false;
  }
};
</script>

<template>
  <div class="h-screen w-screen flex bg-white overflow-hidden">
    <!-- Left Section: Branding -->
    <div class="hidden lg:flex w-1/2 h-full bg-gradient-to-br from-blue-600 to-indigo-900 relative flex-col items-center justify-center p-12 text-center text-white">
      <div class="absolute inset-0 opacity-20">
         <div class="absolute top-[-10%] left-[-10%] w-[40rem] h-[40rem] bg-white rounded-full blur-[120px]"></div>
         <div class="absolute bottom-[-10%] right-[-10%] w-[40rem] h-[40rem] bg-blue-400 rounded-full blur-[120px]"></div>
      </div>
      
      <div class="relative z-10 flex flex-col items-center">
        <div class="w-24 h-24 bg-white/10 backdrop-blur-lg rounded-3xl flex items-center justify-center mb-8 border border-white/20 shadow-xl">
           <GraduationCap class="w-12 h-12 text-white" />
        </div>
        <h1 class="text-5xl font-black mb-4 tracking-tight drop-shadow-md">智慧考评系统</h1>
        <p class="text-lg text-blue-100 font-medium tracking-wide opacity-90 max-w-md leading-relaxed">
          公平 · 公正 · 高效
        </p>
      </div>
    </div>

    <!-- Right Section: Login Form -->
    <div class="w-full lg:w-1/2 h-full flex flex-col items-center justify-center bg-gray-50 px-6 sm:px-12">
      <div class="w-full max-w-[400px] bg-white p-8 sm:p-10 rounded-[2rem] shadow-2xl shadow-gray-200/50 border border-white">
        <div class="mb-8 text-left">
          <h2 class="text-3xl font-extrabold text-gray-900 mb-2">欢迎登录</h2>
          <p class="text-gray-400 text-sm font-medium">请验证您的考生身份信息</p>
        </div>

        <div class="space-y-6">
          <!-- Name Input -->
          <div>
            <label class="block text-sm font-bold text-gray-700 mb-2.5 ml-1">姓名</label>
            <div class="group flex items-center bg-gray-50 border-2 border-transparent focus-within:bg-white focus-within:border-blue-500 rounded-2xl transition-all duration-200 hover:bg-white hover:shadow-sm">
              
              <input 
                v-model="name"
                type="text" 
                placeholder="请输入您的真实姓名"
                class="w-full py-3.5 pl-5 bg-transparent border-none outline-none text-gray-800 font-bold placeholder-gray-400"
              />
            </div>
          </div>

          <!-- Ticket Number Input -->
          <div>
            <label class="block text-sm font-bold text-gray-700 mb-2.5 ml-1">准考证号</label>
            <div class="group flex items-center bg-gray-50 border-2 border-transparent focus-within:bg-white focus-within:border-blue-500 rounded-2xl transition-all duration-200 hover:bg-white hover:shadow-sm">
              
              <input 
                v-model="ticketNumber"
                type="text" 
                placeholder="请输入10位准考证号"
                maxlength="10"
                class="w-full py-3.5 pl-5 bg-transparent border-none outline-none text-gray-800 font-bold placeholder-gray-400 tracking-wide"
              />
            </div>
          </div>

          <!-- Submit Button -->
          <div class="pt-2">
            <button 
              @click="handleLogin"
              :disabled="loading"
              class="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-4 rounded-2xl shadow-lg shadow-blue-500/30 active:scale-[0.98] transition-all duration-200 flex items-center justify-center disabled:opacity-70 disabled:cursor-not-allowed group"
            >
               <div v-if="loading" class="animate-spin w-5 h-5 border-2 border-white/30 border-t-white rounded-full"></div>
               <span v-else class="flex items-center">
                 立即进入 <ArrowRight class="w-5 h-5 ml-2 group-hover:translate-x-1 transition-transform" />
               </span>
            </button>
          </div>
        </div>

        <div class="mt-8 text-center">
           <p class="text-xs text-gray-300 font-medium">遇到问题？请联系监考老师</p>
        </div>
      </div>
      
      <div class="mt-8 text-center text-gray-300 text-xs font-semibold">
         &copy; 2026 Smart Exam System
      </div>
    </div>

    <!-- Alert Component -->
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
