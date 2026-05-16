<script setup lang="ts">
import { Trophy, Home, Share2 } from 'lucide-vue-next';

const props = defineProps<{
  score: number;
}>();

const emit = defineEmits(['restart']);
</script>

<template>
  <div class="min-h-screen bg-[#f8fbff] flex items-center justify-center p-6 relative overflow-hidden">
    <!-- Abstract Background Decor -->
    <div class="absolute -top-20 -left-20 w-80 h-80 bg-primary-100 rounded-full blur-3xl opacity-40"></div>
    <div class="absolute -bottom-20 -right-20 w-80 h-80 bg-indigo-100 rounded-full blur-3xl opacity-40"></div>
    
    <div class="max-w-lg w-full bg-white rounded-[48px] shadow-2xl shadow-primary-100/50 p-12 text-center relative z-10 border border-gray-100 transform transition-all hover:scale-[1.01]">
      <div class="relative mb-10">
         <div class="w-32 h-32 bg-gradient-to-tr from-yellow-400 to-orange-300 rounded-[40px] flex items-center justify-center mx-auto shadow-2xl shadow-yellow-200 rotate-6 transform hover:rotate-12 transition-transform duration-500">
            <Trophy class="text-white w-16 h-16" />
         </div>
         <!-- Particle effects would be nice, but we stick to CSS/Windi -->
         <div class="absolute top-0 right-1/4 w-3 h-3 bg-pink-400 rounded-full animate-bounce"></div>
         <div class="absolute bottom-4 left-1/4 w-2 h-2 bg-blue-400 rounded-full animate-ping"></div>
      </div>
      
      <h1 class="text-4xl font-black text-gray-900 mb-2">考试圆满完成!</h1>
      <p class="text-gray-400 font-medium mb-10">这是您汗水与智慧的结晶</p>
      
      <div class="relative mb-12 group">
        <div class="absolute -inset-4 bg-gradient-to-r from-primary-600 to-indigo-600 rounded-[40px] opacity-10 blur-xl group-hover:opacity-20 transition-opacity"></div>
        <div class="relative bg-gradient-to-r from-primary-600 to-indigo-600 rounded-[32px] p-8 text-white shadow-2xl shadow-primary-500/20">
          <p class="text-[10px] font-black uppercase tracking-[0.2em] mb-2 opacity-80">考试得分</p>
          <div class="flex items-center justify-center">
            <span class="text-7xl font-black tracking-tight tabular-nums">{{ score }}</span>
            <span class="text-2xl font-bold ml-2 opacity-80">分</span>
          </div>
        </div>
      </div>
      
      <div class="grid grid-cols-1 gap-4">
        <button 
          @click="emit('restart')"
          class="flex items-center justify-center py-4 px-6 bg-gray-50 hover:bg-gray-100 text-gray-700 rounded-2xl font-bold transition-all border border-gray-100"
        >
          <Home class="w-5 h-5 mr-3" />
          返回首页
        </button>
        
      </div>
      
      <p class="mt-10 text-sm text-gray-400 font-medium flex items-center justify-center">
        <Share2 class="w-4 h-4 mr-2" />
        成绩已同步至教务系统
      </p>
    </div>
  </div>
</template>

<style scoped>
@keyframes float {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-10px); }
}
</style>
