.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTaskSimpleWaitForBus:byte
public CTaskSimpleWaitForBus__ctor
.text segment byte public use32 'CODE'
CTaskSimpleWaitForBus__ctor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTaskSimpleWaitForBus
mov dword ptr [esi + 8], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
