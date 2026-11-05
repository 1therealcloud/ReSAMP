.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed:near
public _ZN4CPed17ReleaseCoverPointEv
public loc_5e028d
.text segment byte public use32 'CODE'
_ZN4CPed17ReleaseCoverPointEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0788h]
test ecx, ecx
je short loc_5e028d
push esi
call near ptr _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed
mov dword ptr [esi + 0788h], 0
loc_5e028d:
pop esi
ret
db 090h
.text ends
end
