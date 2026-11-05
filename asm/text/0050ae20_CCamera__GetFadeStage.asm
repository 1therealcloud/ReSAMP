.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public CCamera__GetFadeStage
public loc_50ae36
public loc_50ae4c
.text segment byte public use32 'CODE'
CCamera__GetFadeStage:
fld dword ptr [ecx + 0BFCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_50ae36
xor eax, eax
ret
loc_50ae36:
cmp dword ptr [ecx + 0BFCh], 0437F0000h
mov eax, 2
je short loc_50ae4c
mov eax, 1
loc_50ae4c:
ret
db 090h,090h,090h
.text ends
end
