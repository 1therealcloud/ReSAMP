.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN17CEntryExitManager33GetPositionRelativeToOutsideWorldER7CVector:near
public _Z29FindPlayerCentreOfWorldForMapi
.text segment byte public use32 'CODE'
_Z29FindPlayerCentreOfWorldForMapi:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _Z23FindPlayerCentreOfWorldi
mov ecx, dword ptr [eax]
mov dword ptr [esp + 4], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 8], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 4]
push ecx
mov dword ptr [esp + 010h], eax
call near ptr _ZN17CEntryExitManager33GetPositionRelativeToOutsideWorldER7CVector
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edx + 8], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
