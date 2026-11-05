.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4PlayEv:near
public _ZN10FxSystem_c11PlayAndKillEv
public loc_4aa3e6
.text segment byte public use32 'CODE'
_ZN10FxSystem_c11PlayAndKillEv:
push esi
mov esi, ecx
call near ptr _ZN10FxSystem_c4PlayEv
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + 01Ah]
test cl, cl
jne short loc_4aa3e6
mov byte ptr [esi + 051h], 1
loc_4aa3e6:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
