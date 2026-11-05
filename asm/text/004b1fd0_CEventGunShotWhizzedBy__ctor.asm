.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGunShot__ctor:near
extern __vt__CEventGunShotWhizzedBy:byte
public CEventGunShotWhizzedBy__ctor
.text segment byte public use32 'CODE'
CEventGunShotWhizzedBy__ctor:
mov eax, dword ptr [esp + 010h]
push esi
push eax
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 024h]
push eax
mov ecx, esi
call near ptr CEventGunShot__ctor
mov dword ptr [esi], offset __vt__CEventGunShotWhizzedBy
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
