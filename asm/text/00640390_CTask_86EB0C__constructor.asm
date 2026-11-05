.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEnterCar__CTaskComplexEnterCar:near
extern __vt__CTask_86EB0C:byte
public CTask_86EB0C__constructor
.text segment byte public use32 'CODE'
CTask_86EB0C__constructor:
mov eax, dword ptr [esp + 4]
push esi
push 0
push 0
push 1
push 1
push eax
mov esi, ecx
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
mov dword ptr [esi], offset __vt__CTask_86EB0C
mov dword ptr [esi + 01Ch], 0Ah
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
