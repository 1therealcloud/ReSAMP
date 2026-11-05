.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CDummyC2Ev:near
extern _ZTV12CDummyObject:byte
public _ZN12CDummyObjectC2Ev
.text segment byte public use32 'CODE'
_ZN12CDummyObjectC2Ev:
push esi
mov esi, ecx
call near ptr _ZN6CDummyC2Ev
mov dword ptr [esi], offset _ZTV12CDummyObject
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
