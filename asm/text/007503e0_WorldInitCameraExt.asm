.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _WorldCameraBeginUpdate:near
extern _WorldCameraEndUpdate:near
extern _WorldCameraSync:near
extern unk_c925a4:byte
public _WorldInitCameraExt
.text segment byte public use32 'CODE'
_WorldInitCameraExt:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c925a4]
add ecx, eax
xor edx, edx
push esi
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], edx
mov esi, dword ptr [eax + 018h]
mov dword ptr [ecx + 010h], esi
mov esi, dword ptr [eax + 01Ch]
mov dword ptr [ecx + 014h], esi
mov esi, dword ptr [eax + 010h]
mov dword ptr [ecx + 018h], esi
mov dword ptr [eax + 010h], offset _WorldCameraSync
mov dword ptr [eax + 018h], offset _WorldCameraBeginUpdate
mov dword ptr [eax + 01Ch], offset _WorldCameraEndUpdate
mov dword ptr [ecx + 0Ch], edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
