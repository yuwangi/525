
import axios from 'axios';

const api = axios.create({
  baseURL: '/api',
  timeout: 5000,
});

export const login = (data: { name: string; ticketNumber: string }) => api.post('/candidate/login', data);
export const getQuestions = () => api.get('/exam/questions');
export const submitExam = (data: { candidateId: number; answers: Record<number, string> }) => api.post('/exam/submit', data);

export default api;
