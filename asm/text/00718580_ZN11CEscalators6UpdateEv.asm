.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEscalator6UpdateEv:near
extern _ZN11CEscalators6aArrayE:byte
extern _ZN7CReplay4ModeE:byte
extern unk_c713a8:byte
public _ZN11CEscalators6UpdateEv
public loc_718590
public loc_71859e
public loc_7185ad
.text segment byte public use32 'CODE'
_ZN11CEscalators6UpdateEv:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_7185ad
push esi
mov esi, offset _ZN11CEscalators6aArrayE
nop
loc_718590:
mov al, byte ptr [esi + 078h]
test al, al
je short loc_71859e
mov ecx, esi
call near ptr _ZN10CEscalator6UpdateEv
loc_71859e:
add esi, 0150h
cmp esi, offset unk_c713a8
jl short loc_718590
pop esi
loc_7185ad:
ret
db 090h,090h
.text ends
end
