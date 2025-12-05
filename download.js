async function downloadVideo(url) {
  try {
    console.log('Downloading from:', url)

    const res = await fetch(url)

    if (!res.ok) {
      throw new Error(`Failed to fetch: ${res.status} ${res.statusText}`)
    }

    const blob = await res.blob()
    const ext = blob.type.split('/')[1] || 'mp4' // default to mp4
    const filename = `video_${Date.now()}.${ext}`

    const downloadUrl = URL.createObjectURL(blob)
    const a = document.createElement('a')
    a.href = downloadUrl
    a.download = filename
    document.body.appendChild(a)
    a.click()
    document.body.removeChild(a)
    URL.revokeObjectURL(downloadUrl)

    console.log('Download complete:', filename)
    return { success: true, filename }
  } catch (error) {
    console.error('Download failed:', error)
    return { success: false, error: error.message }
  }
}

// Usage example:
// downloadVideo('https://example.com/video.mp4')
