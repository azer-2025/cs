import request from '@/utils/request'

// List Tournament
export function listTournament(query) {
  return request({
    url: '/tournament/list/list',
    method: 'get',
    params: query
  })
}

// Get Tournament
export function getTournament(tournamentId) {
  return request({
    url: '/tournament/list/' + tournamentId,
    method: 'get'
  })
}

// Add Tournament
export function addTournament(data) {
  return request({
    url: '/tournament/list',
    method: 'post',
    data: data
  })
}

// Update Tournament
export function updateTournament(data) {
  return request({
    url: '/tournament/list',
    method: 'put',
    data: data
  })
}

// Delete Tournament
export function delTournament(tournamentId) {
  return request({
    url: '/tournament/list/' + tournamentId,
    method: 'delete'
  })
}
