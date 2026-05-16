
<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { AlertCircle, CheckCircle2 } from 'lucide-vue-next';

const props = defineProps<{
  show: boolean;
  type: 'success' | 'error' | 'warning';
  title: string;
  message: string;
}>();

const emit = defineEmits(['close']);

const visible = ref(false);

onMounted(() => {
  if (props.show) {
    visible.value = true;
    if (props.type !== 'error') {
      setTimeout(() => {
        close();
      }, 3000);
    }
  }
});

const close = () => {
  visible.value = false;
  setTimeout(() => {
    emit('close');
  }, 300);
};
</script>

<template>
  <div v-if="show" class="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black bg-opacity-30 backdrop-blur-sm transition-opacity duration-300" :class="visible ? 'opacity-100' : 'opacity-0'">
    <div class="bg-white rounded-2xl shadow-2xl p-6 max-w-sm w-full transform transition-all duration-300" :class="visible ? 'scale-100 opacity-100' : 'scale-90 opacity-0'">
      <div class="flex flex-col items-center text-center">
        <div v-if="type === 'success'" class="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mb-4">
          <CheckCircle2 class="text-green-500 w-10 h-10" />
        </div>
        <div v-else-if="type === 'error'" class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mb-4">
          <AlertCircle class="text-red-500 w-10 h-10" />
        </div>
        <div v-else class="w-16 h-16 bg-yellow-100 rounded-full flex items-center justify-center mb-4">
          <AlertCircle class="text-yellow-500 w-10 h-10" />
        </div>
        
        <h3 class="text-xl font-bold text-gray-900 mb-2">{{ title }}</h3>
        <p class="text-gray-600 mb-6">{{ message }}</p>
        
        <button @click="close" class="w-full py-3 px-4 rounded-xl font-semibold text-white transition-all duration-200" :class="type === 'error' ? 'bg-red-500 hover:bg-red-600' : 'bg-primary-500 hover:bg-primary-600'">
          确定
        </button>
      </div>
    </div>
  </div>
</template>
