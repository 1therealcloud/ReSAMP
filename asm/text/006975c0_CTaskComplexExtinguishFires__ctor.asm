.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexExtinguishFires:byte
public CTaskComplexExtinguishFires__ctor
.text segment byte public use32 'CODE'
CTaskComplexExtinguishFires__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset __vt__CTaskComplexExtinguishFires
mov dword ptr [esi + 0Ch], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
