<script setup>
import axios from 'axios';
import { onMounted, ref } from 'vue';

const userList = ref([]);

onMounted(() => {
  axios.get('/api/user')
    .then(response => {
      console.log('User data fetched:', response.data);
      userList.value = response.data;
    })
    .catch(error => {
      console.error('Error fetching user data:', error);
    });
});
</script>

<template>

  <div class="common-layout">
    <ElTable :data="userList" style="width: 100%">
      <el-table-column prop="id" label="Id" />
      <el-table-column prop="username" label="Username" />
      <el-table-column prop="password" label="Password" />
      <el-table-column prop="phone" label="Phone" />
      <el-table-column prop="createTime" label="CreateTime" />
      <el-table-column prop="updateTime" label="UpdateTime" />
    </ElTable>
  </div>
</template>

<style scoped></style>
