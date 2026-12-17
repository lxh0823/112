from PIL import Image, ImageDraw, ImageFont, ImageFilter
import random
F='/usr/share/fonts/truetype/wqy/wqy-zenhei.ttc'
def font(s): return ImageFont.truetype(F,s)
NAVY=(10,15,30); TOP=(9,13,25); BOT=(22,30,66)
logo=Image.open('logo.png').convert('RGBA')

def grad(w,h,c1,c2):
    im=Image.new('RGB',(w,h)); d=ImageDraw.Draw(im)
    for y in range(h):
        t=y/(h-1); d.line([(0,y),(w,y)],fill=tuple(int(c1[i]+(c2[i]-c1[i])*t) for i in range(3)))
    return im

def glow(im,cx,cy,r,col,alpha=110):
    g=Image.new('RGBA',im.size,(0,0,0,0)); d=ImageDraw.Draw(g)
    d.ellipse([cx-r,cy-r,cx+r,cy+r],fill=col+(alpha,))
    g=g.filter(ImageFilter.GaussianBlur(r/2))
    im.paste(g,(0,0),g)

# sidebar 164x314
W,H=164,314
im=grad(W,H,TOP,BOT).convert('RGBA')
glow(im,130,40,60,(74,158,255),120); glow(im,20,290,55,(104,89,219),100); glow(im,150,230,35,(46,213,115),60)
d=ImageDraw.Draw(im)
random.seed(7)
for _ in range(40):
    x,y=random.randint(0,W-1),random.randint(0,H-1); s=random.choice([1,1,2]); d.rectangle([x,y,x+s-1,y+s-1],fill=(160,190,255,random.randint(60,150)))
lg=logo.resize((84,84),Image.LANCZOS); im.paste(lg,((W-84)//2,58),lg)
d.rounded_rectangle([18,168,W-18,170],radius=1,fill=(74,158,255,200))
t='小游戏大厅'; f=font(24); w=d.textlength(t,font=f); d.text(((W-w)/2,182),t,font=f,fill=(255,255,255,255))
t='SMALL GAME'; f=font(11); w=d.textlength(t,font=f); d.text(((W-w)/2,218),t,font=f,fill=(122,170,255,255))
t='ONLINE LOBBY'; w=d.textlength(t,font=f); d.text(((W-w)/2,234),t,font=f,fill=(122,170,255,255))
t='联机炮台 · 3D · 塔防'; f=font(11); w=d.textlength(t,font=f); d.text(((W-w)/2,272),t,font=f,fill=(158,172,194,255))
im.convert('RGB').save('sidebar.bmp')

# header 150x57
W,H=150,57
im=grad(W,H,TOP,(18,26,58)).convert('RGBA')
glow(im,120,10,34,(74,158,255),110)
lg=logo.resize((40,40),Image.LANCZOS); im.paste(lg,(W-48,8),lg)
im.convert('RGB').save('header.bmp')
# preview montage
pv=Image.new('RGB',(560,330),(10,15,30)); pv.paste(Image.open('sidebar.bmp'),(8,8)); pv.paste(Image.open('header.bmp'),(190,8)); pv.save('preview_assets.png')
print('ok')
