import { readFileSync, writeFileSync } from "node:fs"
import { join, resolve } from "node:path"
import { fileURLToPath } from "node:url"
import sharp from "sharp"

const here = fileURLToPath(new URL(".", import.meta.url))
const app = resolve(here, "../../app")
const android = "android/app/src/main"
const mac = "macos/Runner/Assets.xcassets"
const ios = "ios/Runner/Assets.xcassets"
const source = readFileSync(join(here, "Kaze-CF.svg"), "utf8").replaceAll("\r\n", "\n")
const cream = "#FFF1DA"
const save = (path, png) => writeFileSync(join(app, path), png)

const art = source.slice(source.indexOf("<defs>"), source.lastIndexOf("</svg>")).trimEnd()
const bannerPath = join(here, "banner.svg")
const template = readFileSync(bannerPath, "utf8").replaceAll("\r\n", "\n")

// Keep the master banner self-contained. Only the mascot comes from the app artwork.
const banner = template.replace(/(<svg id="mascot"[^>]*>)[\s\S]*?<\/svg>/, (_, opening) =>
  opening + "\n        " + art.replace(/\n(?=.)/g, "\n      ") + "\n      </svg>"
)
if (template !== banner) writeFileSync(bannerPath, banner)
const wordmark = banner.match(/<svg id="wordmark"[^>]*>([\s\S]*?)<\/svg>/)[1]

function square(content) {
  return Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024">${content}</svg>`)
}

function mark(width, x = (1024 - width) / 2, y = x) {
  return `<svg width="${width}" height="${width}" x="${x}" y="${y}" viewBox="0 0 576 576">${art}</svg>`
}

// A solid alpha silhouette loses the face in tinted launchers and status bars.
// Inset the belly to keep it distinct from the face even at 18 px.
function monochrome(color, ratio = 1) {
  const body = source.match(/<clipPath id="body-shape">([\s\S]*?)<\/clipPath>/)[1]
  const belly = source.match(/<path id="belly"[^>]*\/>/)[0].replace(/fill="[^"]+"/, 'fill="black"')
  const paths = [
    source.match(/<path id="tail"[^>]*\/>/)[0],
    source.match(/<g id="ears">[\s\S]*?<\/g>/)[0],
    body,
    `<clipPath id="fur">${body}</clipPath>
      <g transform="translate(0 -34)" clip-path="url(#fur)">
        <g transform="translate(37 94) scale(.87)">${belly}</g>
      </g>`,
    source.match(/<path id="face"[^>]*\/>/)[0].replace('fill="url(#cream)"', 'fill="black"'),
    source.match(/<g id="expression"[\s\S]*?<\/g>/)[0].replace("#43232C", "white"),
  ].join("").replace(/fill="url\([^)]+\)"/g, "")
  return square(`<g transform="translate(512 512) scale(${ratio}) translate(-512 -512)">
    <mask id="shape"><g transform="scale(${1024 / 576})" fill="white">${paths}</g></mask>
    <rect width="1024" height="1024" mask="url(#shape)" fill="${color}"/></g>`)
}

function png(svg, size, opaque = false) {
  const image = sharp(svg).resize(size)
  return (opaque ? image.flatten({ background: cream }) : image).png().toBuffer()
}

async function iconSet(svg, sizes) {
  const icons = new Map()
  for (const size of sizes) icons.set(size, await png(svg, size))
  return icons
}

// ICONDIR with a PNG payload per native resolution. A zero dimension denotes 256.
function windowsIcon(icons) {
  const header = Buffer.alloc(6 + icons.size * 16)
  header.writeUInt16LE(1, 2)
  header.writeUInt16LE(icons.size, 4)
  let offset = header.length
  let entry = 6
  for (const [size, data] of icons) {
    header[entry] = header[entry + 1] = size % 256
    header.writeUInt16LE(1, entry + 4)
    header.writeUInt16LE(32, entry + 6)
    header.writeUInt32LE(data.length, entry + 8)
    header.writeUInt32LE(offset, entry + 12)
    offset += data.length
    entry += 16
  }
  return Buffer.concat([header, ...icons.values()])
}

function macIcon(icons) {
  const chunk = (type, bytes) => {
    const header = Buffer.alloc(8)
    header.write(type)
    header.writeUInt32BE(bytes.length + 8, 4)
    return Buffer.concat([header, bytes])
  }
  const sizes = {
    icp4: 16, icp5: 32, icp6: 64, ic07: 128, ic08: 256, ic09: 512, ic10: 1024,
    ic11: 32, ic12: 64, ic13: 256, ic14: 512,
  }
  return chunk("icns", Buffer.concat(Object.entries(sizes).map(([type, size]) => chunk(type, icons.get(size)))))
}

const logo = Buffer.from(source)
const white = monochrome("white")
const black = monochrome("black")
for (const size of [32, 128, 256, 512]) {
  save(`assets/img/logo-${size}.png`, await png(logo, size))
}
save("assets/img/logo-32-white.png", await png(white, 32))
save("assets/img/logo-32-black.png", await png(black, 32))
save("assets/img/logo-512-white.png", await png(white, 512))

const ico = windowsIcon(await iconSet(logo, [16, 20, 24, 32, 40, 48, 64, 96, 128, 256]))
save("windows/runner/resources/app_icon.ico", ico)
save("assets/img/logo.ico", ico)
save("assets/packaging/logo.ico", ico)

const tile = `<rect x="100" y="100" width="824" height="824" rx="186" fill="${cream}"/>${mark(744)}`
const macSizes = await iconSet(square(tile), [16, 32, 64, 128, 256, 512, 1024])
for (const [size, data] of macSizes) {
  save(`${mac}/AppIcon.appiconset/logo-1024-mac-${size}.png`, data)
}
save("macos/ShareExtension/icon.icns", macIcon(macSizes))
save(`${mac}/StatusBarItemIcon.imageset/logo-32-black.png`, await png(black, 32))
for (const [name, color, glyph] of [
  ["Success", "#279554", "M790 164 L846 220 L942 110"],
  ["Error", "#C33B32", "M810 110 L922 222 M810 222 L922 110"],
]) {
  const badge = `<circle cx="866" cy="166" r="144" fill="${color}" stroke="white" stroke-width="14"/>
    <path d="${glyph}" fill="none" stroke="white" stroke-width="32" stroke-linejoin="round" stroke-linecap="round"/>`
  save(`${mac}/AppIconWith${name}Mark.imageset/logo-1024-mac-256.png`, await png(square(tile + badge), 256))
}

for (const catalog of ["AppIcon.appiconset", "LaunchImage.imageset"]) {
  const dir = `${ios}/${catalog}`
  const { images } = JSON.parse(readFileSync(join(app, dir, "Contents.json"), "utf8"))
  for (const { size, scale, filename } of images) {
    const points = size ? parseFloat(size) : 96
    save(`${dir}/${filename}`, await png(size ? square(mark(878)) : logo, points * parseFloat(scale), !!size))
  }
}

// The outermost paws fit inside the 66 dp safe circle on a 108 dp adaptive layer.
const legacy = square(`<circle cx="512" cy="512" r="512" fill="${cream}"/>${mark(854)}`)
const adaptive = square(mark(1024 * 60 / 108))
const themed = monochrome("white", 60 / 108)
for (const [name, density] of Object.entries({ mdpi: 1, hdpi: 1.5, xhdpi: 2, xxhdpi: 3, xxxhdpi: 4 })) {
  const dir = `${android}/res/mipmap-${name}`
  const icon = await png(legacy, 48 * density)
  save(`${dir}/ic_launcher.png`, icon)
  if (name === "xxxhdpi") save(`${dir}/ic_launcher_round.png`, icon)
  save(`${dir}/ic_launcher_foreground.png`, await png(adaptive, 108 * density))
  save(`${dir}/ic_launcher_monochrome.png`, await png(themed, 108 * density))
  save(`${dir}/ic_launcher_quicktile_foreground.png`, await png(white, 108 * density))
}
save(`${android}/ic_launcher-playstore.png`, await png(square(mark(878)), 512, true))
const tv = Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="1280" height="720">
  <rect width="1280" height="720" fill="${cream}"/>
  ${mark(420, 430, 32)}
  <svg x="370" y="468" width="540" height="180" viewBox="0 0 480 160">${wordmark}</svg>
</svg>`)
save(`${android}/res/drawable/banner.png`, await png(tv, 320, true))

await sharp(Buffer.from(banner), { density: 144 }).resize(1880).png().toFile(join(here, "../readme/images/kaze.png"))
