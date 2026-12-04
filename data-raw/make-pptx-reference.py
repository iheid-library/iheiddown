# Makes inst/quarto/_extensions/iheid-slides/iheid-reference.pptx,
# the Pandoc reference document for the `iheid-slides-pptx` format,
# from the Institute's PowerPoint template (Template_Presentation_ppt_colour_EN.potx,
# from the communication service). It is not part of the package.
#
# 1. Unzip the template into a folder:
#      unzip Template_Presentation_ppt_colour_EN.potx -d template
# 2. Run this script with that folder, the output file, and a square logo
#    (the red square of inst/logos/Logo_IHEID_couleur.png):
#      python3 data-raw/make-pptx-reference.py template \
#        inst/quarto/_extensions/iheid-slides/iheid-reference.pptx \
#        inst/quarto/_extensions/iheid-slides/iheid-logo-square.png
#
# The script keeps the layouts without photos, gives four of them the names
# that Pandoc looks for, adds the three other layouts that Pandoc uses,
# adds bullets to lists, and uses the red of the 2025 visual identity.
import os, re, shutil, sys, zipfile
src, out = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
logo = os.path.abspath(sys.argv[3]) if len(sys.argv) > 3 else None
work = out + '.d'
shutil.rmtree(work, ignore_errors=True)
shutil.copytree(src, work)
os.chdir(work)
keep = [10, 20] + list(range(21, 41)) + [50]
rename = {10: 'Title Slide', 20: 'Section Header', 21: 'Title and Content', 22: 'Two Content'}
ct = open('[Content_Types].xml').read()
# Remove the layouts with photos, and the sample slide
mrels = open('ppt/slideMasters/_rels/slideMaster1.xml.rels').read()
master = open('ppt/slideMasters/slideMaster1.xml').read()
for f in os.listdir('ppt/slideLayouts'):
    m = re.fullmatch(r'slideLayout(\d+)\.xml', f)
    if not m or int(m[1]) in keep: continue
    n = m[1]
    os.remove(f'ppt/slideLayouts/{f}'); os.remove(f'ppt/slideLayouts/_rels/{f}.rels')
    rid = re.search(rf'Id="(rId\d+)"[^>]*Target="../slideLayouts/{f}"', mrels) or \
          re.search(rf'Target="../slideLayouts/{f}"[^>]*Id="(rId\d+)"', mrels)
    rid = rid[1]
    mrels = re.sub(rf'<Relationship [^>]*Target="../slideLayouts/{f}"/>', '', mrels)
    master = re.sub(rf'<p:sldLayoutId [^>]*r:id="{rid}"/>', '', master)
    ct = re.sub(rf'<Override PartName="/ppt/slideLayouts/{f}"[^>]*/>', '', ct)
open('ppt/slideMasters/_rels/slideMaster1.xml.rels', 'w').write(mrels)
pres = open('ppt/presentation.xml').read()
prels = open('ppt/_rels/presentation.xml.rels').read()
for f in os.listdir('ppt/slides'):
    if not f.endswith('.xml'): continue
    rid = re.search(rf'Id="(rId\d+)"[^>]*Target="slides/{f}"', prels)[1]
    prels = re.sub(rf'<Relationship [^>]*Target="slides/{f}"/>', '', prels)
    pres = re.sub(rf'<p:sldId [^>]*r:id="{rid}"/>', '', pres)
    ct = re.sub(rf'<Override PartName="/ppt/slides/{f}"[^>]*/>', '', ct)
shutil.rmtree('ppt/slides')
pres = re.sub(r'<p:sldIdLst>\s*</p:sldIdLst>', '', pres)
open('ppt/presentation.xml', 'w').write(pres)
open('ppt/_rels/presentation.xml.rels', 'w').write(prels)
# A presentation, not a template
ct = ct.replace('presentationml.template.main+xml', 'presentationml.presentation.main+xml')
open('[Content_Types].xml', 'w').write(ct)
# Pandoc finds layouts by name, and the title placeholders by type
for n, name in rename.items():
    p = f'ppt/slideLayouts/slideLayout{n}.xml'
    s = open(p).read()
    s = re.sub(r'<p:cSld name="[^"]*"', f'<p:cSld name="{name}"', s)
    if n == 10:
        s = re.sub(r'<p:ph type="body"( sz="quarter")? idx="10"', r'<p:ph type="ctrTitle"\1 idx="10"', s)
        s = re.sub(r'<p:ph type="body"( sz="quarter")? idx="11"', r'<p:ph type="subTitle"\1 idx="11"', s)
    if n == 20:
        s = re.sub(r'<p:ph type="body"( sz="quarter")? idx="15"', r'<p:ph type="title"\1 idx="15"', s)
    open(p, 'w').write(s)
# Pandoc puts content in placeholders that have no type
p = 'ppt/slideLayouts/slideLayout21.xml'
s = open(p).read()
s = re.sub(r'<p:ph type="body"( sz="quarter")? idx="12"', r'<p:ph\1 idx="12"', s)
open(p, 'w').write(s)

# Pandoc also uses three layouts that the template does not have.
# They are made from "Two Content", with the same title and margins.
def shape(id, name, ph, x, y, cx, cy, text):
    return (f'<p:sp><p:nvSpPr><p:cNvPr id="{id}" name="{name}"/><p:cNvSpPr>'
            f'<a:spLocks noGrp="1"/></p:cNvSpPr><p:nvPr>{ph}</p:nvPr></p:nvSpPr>'
            f'<p:spPr><a:xfrm><a:off x="{x}" y="{y}"/><a:ext cx="{cx}" cy="{cy}"/>'
            f'</a:xfrm></p:spPr><p:txBody><a:bodyPr/><a:lstStyle/><a:p><a:r>'
            f'<a:rPr lang="en-US"/><a:t>{text}</a:t></a:r></a:p></p:txBody></p:sp>')
two = open('ppt/slideLayouts/slideLayout22.xml').read()
head = two[:two.index('<p:sp>')]
title = re.search(r'<p:sp>.*?</p:sp>', two)[0]
tail = two[two.index('</p:spTree>'):]
tail = re.sub(r'<p:extLst>.*?</p:extLst>', '', tail)
left, right, top, width, height = 341313, 6097423, 1276350, 5033962, 5059363
new_layouts = {
    51: ('Comparison', title +
         shape(3, 'Text 1', '<p:ph type="body" sz="quarter" idx="13"/>', left, top, width, 500000, 'Heading') +
         shape(4, 'Content 1', '<p:ph sz="quarter" idx="18"/>', left, top + 600000, width, height - 600000, 'Content') +
         shape(5, 'Text 2', '<p:ph type="body" sz="quarter" idx="14"/>', right, top, width, 500000, 'Heading') +
         shape(6, 'Content 2', '<p:ph sz="quarter" idx="19"/>', right, top + 600000, width, height - 600000, 'Content')),
    52: ('Content with Caption', title +
         shape(3, 'Content 1', '<p:ph sz="quarter" idx="18"/>', left, top, 7000000, height, 'Content') +
         shape(4, 'Text 1', '<p:ph type="body" sz="quarter" idx="13"/>', 7600000, top, 4250000, height, 'Caption')),
    53: ('Blank', ''),
}
rels22 = open('ppt/slideLayouts/_rels/slideLayout22.xml.rels').read()
for n, (name, shapes) in new_layouts.items():
    h = re.sub(r'<p:cSld name="[^"]*"', f'<p:cSld name="{name}"', head)
    open(f'ppt/slideLayouts/slideLayout{n}.xml', 'w').write(h + shapes + tail)
    open(f'ppt/slideLayouts/_rels/slideLayout{n}.xml.rels', 'w').write(rels22)
    ct = ct.replace('</Types>', f'<Override PartName="/ppt/slideLayouts/slideLayout{n}.xml" '
                    'ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideLayout+xml"/></Types>')
    mrels = mrels.replace('</Relationships>', f'<Relationship Id="rId{900 + n}" '
                          'Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideLayout" '
                          f'Target="../slideLayouts/slideLayout{n}.xml"/></Relationships>')
    master = master.replace('</p:sldLayoutIdLst>', f'<p:sldLayoutId id="{2147483900 + n}" r:id="rId{900 + n}"/></p:sldLayoutIdLst>')
open('[Content_Types].xml', 'w').write(ct)
open('ppt/slideMasters/_rels/slideMaster1.xml.rels', 'w').write(mrels)
open('ppt/slideMasters/slideMaster1.xml', 'w').write(master)

# Bullets for lists, as in the "List" layout of the template.
# Pandoc gives plain paragraphs no bullet, so only lists show one.
master = open('ppt/slideMasters/slideMaster1.xml').read()
body = re.search(r'<p:bodyStyle>.*?</p:bodyStyle>', master, re.S)[0]
new_body = body
for lvl in (1, 2, 3):
    ppr = re.search(rf'<a:lvl{lvl}pPr[^>]*>.*?</a:lvl{lvl}pPr>', new_body, re.S)[0]
    new_ppr = re.sub(r'marL="0"', f'marL="{342900 * lvl}"', ppr, count=1)
    new_ppr = re.sub(r'indent="0"', 'indent="-342900"', new_ppr, count=1)
    new_ppr = new_ppr.replace('<a:buFont', '<a:buClr><a:srgbClr val="E2001A"/></a:buClr><a:buFont', 1)
    new_ppr = re.sub(r'<a:buNone ?/>', '<a:buChar char="&#8226;"/>', new_ppr, count=1)
    new_body = new_body.replace(ppr, new_ppr)
open('ppt/slideMasters/slideMaster1.xml', 'w').write(master.replace(body, new_body))

# A sharper copy of the square logo
if logo is not None:
    shutil.copy(logo, 'ppt/media/image2.png')

# The institutional red of the 2025 visual identity
for d, _, files in os.walk('ppt'):
    for f in files:
        if f.endswith('.xml'):
            p = os.path.join(d, f); s = open(p).read()
            t = s.replace('val="FF0000"', 'val="E2001A"')
            if t != s: open(p, 'w').write(t)
# Remove the images that no part uses any more
used = set()
for d, _, files in os.walk('.'):
    for f in files:
        if f.endswith('.rels'):
            used |= set(re.findall(r'media/([^"]+)', open(os.path.join(d, f)).read()))
for f in os.listdir('ppt/media'):
    if f not in used: os.remove(f'ppt/media/{f}')
os.chdir('..')
if os.path.exists(out): os.remove(out)
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    z.write(os.path.join(work, '[Content_Types].xml'), '[Content_Types].xml')
    for d, _, files in os.walk(work):
        for f in files:
            full = os.path.join(d, f); arc = os.path.relpath(full, work)
            if arc != '[Content_Types].xml': z.write(full, arc)
shutil.rmtree(work)
print(out, os.path.getsize(out))
