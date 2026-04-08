import request from '@/utils/request'

export function getTournamentList(query) {
  return request({
    url: '/tournament/list/list',
    method: 'get',
    params: query
  })
}

export function getTournament(tournamentId) {
  return request({
    url: '/tournament/list/' + tournamentId,
    method: 'get'
  })
}

export function getCarouselList(query) {
  return request({
    url: '/tournament/carousel/list',
    method: 'get',
    params: query
  })
}

export function getMatchList(query) {
  return request({
    url: '/tournament/match/list',
    method: 'get',
    params: query
  })
}

export function enroll(data) {
  return request({
    url: '/tournament/enrollment',
    method: 'post',
    data
  })
}

export function getTeamList(query) {
  return request({
    url: '/tournament/team/list',
    method: 'get',
    params: query
  })
}

export function getMatch(matchId) {
  return request({
    url: '/tournament/match/' + matchId,
    method: 'get'
  })
}

export function updateMatch(data) {
  return request({
    url: '/tournament/match',
    method: 'put',
    data
  })
}

export function addTeam(data) {
  return request({
    url: '/tournament/team',
    method: 'post',
    data
  })
}

export function getTeam(teamId) {
  return request({
    url: '/tournament/team/' + teamId,
    method: 'get'
  })
}

export function getTeamMembers(teamId) {
  return request({
    url: '/tournament/team/' + teamId + '/members',
    method: 'get'
  })
}

export function leaveTeam() {
  return request({
    url: '/tournament/team/leave',
    method: 'post'
  })
}

export function joinTeam(inviteCode) {
  return request({
    url: '/tournament/team/join',
    method: 'post',
    data: { inviteCode }
  })
}

export function kickMember(userId) {
  return request({
    url: '/tournament/team/kick/' + userId,
    method: 'post'
  })
}

export function transferCaptain(userId) {
  return request({
    url: '/tournament/team/transfer/' + userId,
    method: 'post'
  })
}

export function updateTeam(data) {
  return request({
    url: '/tournament/team',
    method: 'put',
    data
  })
}