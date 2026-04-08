import request from '@/utils/request'

export function login(data) {
  return request({
    url: '/tournament/frontuser/login', // Need to implement this in backend or use a placeholder
    method: 'post',
    data
  })
}

export function register(data) {
  return request({
    url: '/tournament/frontuser/register',
    method: 'post',
    data
  })
}

export function getFrontUser(userId) {
  return request({
    url: '/tournament/frontuser/' + userId,
    method: 'get'
  })
}

export function getUserProfile() {
  return request({
    url: '/tournament/frontuser/profile',
    method: 'get'
  })
}

export function updateUserProfile(data) {
  return request({
    url: '/tournament/frontuser/profile',
    method: 'put',
    data
  })
}