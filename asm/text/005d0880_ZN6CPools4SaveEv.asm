.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11SavePedPoolEv:near
extern _ZN6CPools14SaveObjectPoolEv:near
public _ZN6CPools4SaveEv
public loc_5d088a
.text segment byte public use32 'CODE'
_ZN6CPools4SaveEv:
call near ptr _ZN6CPools11SavePedPoolEv
test al, al
jne short loc_5d088a
ret
loc_5d088a:
jmp near ptr _ZN6CPools14SaveObjectPoolEv
db 090h
.text ends
end
