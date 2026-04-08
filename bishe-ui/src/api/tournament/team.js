import request from '@/utils/request'

// List Team
export function listTeam(query) {
  return request({
    url: '/tournament/team/list',
    method: 'get',
    params: query
  })
}

// Get Team
export function getTeam(teamId) {
  return request({
    url: '/tournament/team/' + teamId,
    method: 'get'
  })
}

// Add Team
export function addTeam(data) {
  return request({
    url: '/tournament/team',
    method: 'post',
    data: data
  })
}

// Update Team
export function updateTeam(data) {
  return request({
    url: '/tournament/team',
    method: 'put',
    data: data
  })
}

// Delete Team
export function delTeam(teamId) {
  return request({
    url: '/tournament/team/' + teamId,
    method: 'delete'
  })
}
