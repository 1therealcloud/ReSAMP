.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV35CTaskComplexTurnToFaceEntityOrCoord:byte
public _ZN35CTaskComplexTurnToFaceEntityOrCoordC2ERK7CVectorff
.text segment byte public use32 'CODE'
_ZN35CTaskComplexTurnToFaceEntityOrCoordC2ERK7CVectorff:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 8]
xor eax, eax
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 010h], al
mov dword ptr [esi], offset _ZTV35CTaskComplexTurnToFaceEntityOrCoord
mov edx, dword ptr [ecx]
lea eax, [esi + 014h]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 020h], edx
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
