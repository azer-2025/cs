import request from '@/utils/request'

// List Enrollment
export function listEnrollment(query) {
  return request({
    url: '/tournament/enrollment/list',
    method: 'get',
    params: query
  })
}

// Get Enrollment
export function getEnrollment(enrollmentId) {
  return request({
    url: '/tournament/enrollment/' + enrollmentId,
    method: 'get'
  })
}

// Add Enrollment
export function addEnrollment(data) {
  return request({
    url: '/tournament/enrollment',
    method: 'post',
    data: data
  })
}

// Update Enrollment
export function updateEnrollment(data) {
  return request({
    url: '/tournament/enrollment',
    method: 'put',
    data: data
  })
}

// Delete Enrollment
export function delEnrollment(enrollmentId) {
  return request({
    url: '/tournament/enrollment/' + enrollmentId,
    method: 'delete'
  })
}
