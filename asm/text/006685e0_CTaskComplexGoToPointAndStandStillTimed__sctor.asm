.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern __vt__CTaskComplexGoToPointAndStandStillTimed:byte
public CTaskComplexGoToPointAndStandStillTimed__sctor
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAndStandStillTimed__sctor:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
push ebx
push esi
xor ebx, ebx
push ebx
push ebx
push eax
mov eax, dword ptr [esp + 018h]
mov esi, ecx
mov ecx, dword ptr [esp + 020h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi], offset __vt__CTaskComplexGoToPointAndStandStillTimed
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 030h], ebx
mov byte ptr [esi + 034h], bl
mov byte ptr [esi + 035h], bl
mov eax, esi
pop esi
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
