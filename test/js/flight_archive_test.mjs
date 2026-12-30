import assert from "node:assert/strict"
import test from "node:test"
import {FlightArchive} from "../../assets/js/uploaders/flight_archive.js"

function upload(t, {cancelled = false} = {}) {
  const log = []
  const Original = globalThis.XMLHttpRequest
  class Request extends EventTarget {
    readyState = 0
    upload = new EventTarget()
    open(method, url) {
      this.readyState = 1
      log.push([method, url])
    }
    setRequestHeader() {}
    send() { log.push("sent") }
    abort() {
      log.push("aborted")
      this.dispatchEvent(new Event("abort"))
    }
  }
  const request = new Request()
  globalThis.XMLHttpRequest = class { constructor() { return request } }
  t.after(() => {
    if (Original) globalThis.XMLHttpRequest = Original
    else delete globalThis.XMLHttpRequest
  })

  let complete = () => log.push("submitted")
  let withdraw, leave
  const entry = {
    file: new Blob(["inventory"]),
    meta: {url: "/archive/local"},
    onDone(callback) { complete = callback },
    onCancel(callback) {
      withdraw = callback
      if (cancelled) callback()
    },
    progress(percent) {
      log.push(percent)
      if (percent === 100) complete()
    },
    error() { log.push("failed") }
  }
  FlightArchive([entry], callback => { leave = callback })
  return {request, log, withdraw, leave}
}

test("only archive acceptance lets LiveView finish the form", t => {
  const {request, log} = upload(t)
  request.upload.dispatchEvent(Object.assign(new Event("progress"), {
    lengthComputable: true, loaded: 9, total: 9
  }))
  assert.deepEqual(log, [["PUT", "/archive/local"], "sent", 99])
  request.status = 201
  request.dispatchEvent(new Event("load"))
  assert.deepEqual(log.slice(-2), [100, "submitted"])
})

test("withdrawing an entry stops the request once without reporting a transfer error", t => {
  const {withdraw, leave, log} = upload(t)
  withdraw()
  leave()
  assert.deepEqual(log.slice(1), ["sent", "aborted"])
})

test("a cancellation before registration skips the PUT", t => {
  const {log} = upload(t, {cancelled: true})
  assert.deepEqual(log, [])
})

test("a rejected PUT reports one failure and leaves the form unsubmitted", t => {
  const {request, log} = upload(t)
  request.status = 422
  request.dispatchEvent(new Event("load"))
  request.dispatchEvent(new Event("error"))
  assert.deepEqual(log.slice(1), ["sent", "failed"])
})
