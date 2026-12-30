// Encrypts a file with the download code: "GLASS1", 16 bytes salt, 12 bytes nonce, AES-256-GCM ciphertext and tag.
// Usage: DOWNLOAD_CODE=… node seal.mjs <input> <output>
import { createCipheriv, pbkdf2Sync, randomBytes } from 'node:crypto'
import { readFileSync, writeFileSync } from 'node:fs'

const [input, output] = process.argv.slice(2)
const code = (process.env.DOWNLOAD_CODE ?? '').trim()
if (code.length < 16) throw new Error('DOWNLOAD_CODE must be at least 16 characters')
const salt = randomBytes(16), nonce = randomBytes(12)
const cipher = createCipheriv('aes-256-gcm', pbkdf2Sync(code, salt, 1_000_000, 32, 'sha256'), nonce)
const body = Buffer.concat([cipher.update(readFileSync(input)), cipher.final()])
writeFileSync(output, Buffer.concat([Buffer.from('GLASS1'), salt, nonce, body, cipher.getAuthTag()]))
