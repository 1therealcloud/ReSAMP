.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhh11AnimationId12AssocGroupIdb:near
extern __vt__CTask_870B50:byte
public CTask_870B50__constructor2
.text segment byte public use32 'CODE'
CTask_870B50__constructor2:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 014h]
push esi
push eax
mov eax, dword ptr [esp + 018h]
mov esi, ecx
mov ecx, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 018h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhh11AnimationId12AssocGroupIdb
mov ecx, dword ptr [esp + 024h]
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_870B50
mov dword ptr [esi + 03Ch], ecx
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 048h], eax
mov eax, esi
pop esi
ret 020h
db 090h,090h,090h,090h,090h
.text ends
end
