const TOKEN_KEY = 'token'

export function getToken() {
  const token = localStorage.getItem(TOKEN_KEY)
  if (!token || token === 'undefined' || token === 'null' || token === 'mock-token') {
    return ''
  }
  return token
}

export function setToken(token) {
  if (!token) {
    removeToken()
    return
  }
  localStorage.setItem(TOKEN_KEY, token)
}

export function removeToken() {
  localStorage.removeItem(TOKEN_KEY)
}

export function hasToken() {
  return !!getToken()
}
