.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11LoadPedPoolEv:near
extern _ZN6CPools14LoadObjectPoolEv:near
public _ZN6CPools4LoadEv
public loc_5d089a
.text segment byte public use32 'CODE'
_ZN6CPools4LoadEv:
call near ptr _ZN6CPools11LoadPedPoolEv
test al, al
jne short loc_5d089a
ret
loc_5d089a:
jmp near ptr _ZN6CPools14LoadObjectPoolEv
db 090h
.text ends
end
