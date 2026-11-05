.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEnterCar__CTaskComplexEnterCar:near
extern __vt__CTask_86EADC:byte
public CTask_86EADC__constructor
.text segment byte public use32 'CODE'
CTask_86EADC__constructor:
mov eax, dword ptr [esp + 0Ch]
push esi
push eax
push 0
push 0
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
push 0
push ecx
mov ecx, esi
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi], offset __vt__CTask_86EADC
mov dword ptr [esi + 01Ch], edx
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
