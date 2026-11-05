.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_86F5FC:byte
public CTask_86F5FC__constructor
.text segment byte public use32 'CODE'
CTask_86F5FC__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset __vt__CTask_86F5FC
mov edx, dword ptr [ecx]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
