.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGoToPointAiming__ctor:near
extern __vt__CTaskComplexGoToPointShooting:byte
public CTaskComplexGoToPointShooting__ctor
.text segment byte public use32 'CODE'
CTaskComplexGoToPointShooting__ctor:
mov eax, dword ptr [esp + 020h]
push esi
push eax
mov eax, dword ptr [esp + 018h]
mov esi, ecx
mov ecx, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 020h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 01Ch]
push ecx
push edx
push eax
mov ecx, esi
call near ptr CTaskComplexGoToPointAiming__ctor
mov dword ptr [esi], offset __vt__CTaskComplexGoToPointShooting
mov eax, esi
pop esi
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
