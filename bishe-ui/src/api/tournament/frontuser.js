import request from '@/utils/request'

// List Front User
export function listFrontUser(query) {
  return request({
    url: '/tournament/frontuser/list',
    method: 'get',
    params: query
  })
}

// Get Front User
export function getFrontUser(userId) {
  return request({
    url: '/tournament/frontuser/' + userId,
    method: 'get'
  })
}

// Add Front User
export function addFrontUser(data) {
  return request({
    url: '/tournament/frontuser',
    method: 'post',
    data: data
  })
}

// Update Front User
export function updateFrontUser(data) {
  return request({
    url: '/tournament/frontuser',
    method: 'put',
    data: data
  })
}

// Delete Front User
export function delFrontUser(userId) {
  return request({
    url: '/tournament/frontuser/' + userId,
    method: 'delete'
  })
}
