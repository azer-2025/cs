import request from '@/utils/request'

// 获取我的比赛列表
export function getMyMatches(params) {
  return request({
    url: '/tournament/match/myMatches',
    method: 'get',
    params
  })
}

// 获取比赛详情
export function getMatchDetail(matchId) {
  return request({
    url: '/tournament/match/' + matchId,
    method: 'get'
  })
}

// 更新比赛地图/状态 (BP Phase)
export function updateMatchMap(data) {
  return request({
    url: '/tournament/match/updateInfo',
    method: 'put',
    data
  })
}

// 提交比赛结果 (Result Phase) - Can use the same endpoint if backend handles it dynamically
export function submitMatchResult(data) {
  return request({
    url: '/tournament/match/updateInfo',
    method: 'put',
    data
  })
}

// Ban Map
export function banMap(data) {
  return request({
    url: '/tournament/match/banMap',
    method: 'post',
    data
  })
}

// 上传比赛凭证
export function uploadProof(data) {
  return request({
    url: '/common/upload',
    method: 'post',
    data,
    headers: { 'Content-Type': 'multipart/form-data' }
  })
}
