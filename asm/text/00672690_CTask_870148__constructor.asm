.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_wander__constructor:near
extern __vt__CTask_870148:byte
public CTask_870148__constructor
.text segment byte public use32 'CODE'
CTask_870148__constructor:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
push edx
mov ecx, esi
call near ptr CTask_wander__constructor
mov dword ptr [esi], offset __vt__CTask_870148
mov dword ptr [esi + 038h], 0
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
