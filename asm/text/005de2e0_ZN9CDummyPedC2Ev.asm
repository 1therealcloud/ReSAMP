.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CDummyC2Ev:near
extern _ZTV9CDummyPed:byte
public _ZN9CDummyPedC2Ev
.text segment byte public use32 'CODE'
_ZN9CDummyPedC2Ev:
push esi
mov esi, ecx
call near ptr _ZN6CDummyC2Ev
mov dword ptr [esi], offset _ZTV9CDummyPed
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
