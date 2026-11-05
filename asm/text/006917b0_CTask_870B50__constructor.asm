.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i:near
extern __vt__CTask_870B50:byte
public CTask_870B50__constructor
.text segment byte public use32 'CODE'
CTask_870B50__constructor:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 010h]
push esi
push 0
push eax
mov eax, dword ptr [esp + 018h]
mov esi, ecx
mov ecx, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 018h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i
mov eax, dword ptr [esp + 020h]
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi], offset __vt__CTask_870B50
mov dword ptr [esi + 040h], 0
mov dword ptr [esi + 044h], 0
mov dword ptr [esi + 048h], 0
mov eax, esi
pop esi
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
