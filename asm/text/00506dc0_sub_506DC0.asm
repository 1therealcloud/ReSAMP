.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN26CAEGlobalWeaponAudioEntityD2Ev:near
extern _ZdlPv:near
public _sub_506DC0
public loc_506dd8
.text segment byte public use32 'CODE'
_sub_506DC0:
push esi
mov esi, ecx
call near ptr _ZN26CAEGlobalWeaponAudioEntityD2Ev
test byte ptr [esp + 8], 1
je short loc_506dd8
push esi
call near ptr _ZdlPv
add esp, 4
loc_506dd8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
