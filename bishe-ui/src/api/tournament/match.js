import request from '@/utils/request'

// List Match
export function listMatch(query) {
  return request({
    url: '/tournament/match/list',
    method: 'get',
    params: query
  })
}

// Get Match
export function getMatch(matchId) {
  return request({
    url: '/tournament/match/' + matchId,
    method: 'get'
  })
}

// Add Match
export function addMatch(data) {
  return request({
    url: '/tournament/match',
    method: 'post',
    data: data
  })
}

// Update Match
export function updateMatch(data) {
  return request({
    url: '/tournament/match',
    method: 'put',
    data: data
  })
}

// Delete Match
export function delMatch(matchId) {
  return request({
    url: '/tournament/match/' + matchId,
    method: 'delete'
  })
}
