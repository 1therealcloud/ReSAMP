.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_870B2C:byte
extern _eh_handler_6913a0:near
public _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i
public loc_69142e
public loc_691443
.text segment byte public use32 'CODE'
_ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i:
push -1
push offset _eh_handler_6913a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edx, dword ptr [esp + 01Ch]
xor ecx, ecx
mov dword ptr [esi + 8], edx
mov dl, byte ptr [esp + 024h]
lea eax, [esi + 8]
mov dword ptr [esi], offset __vt__CTask_870B2C
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], ecx
mov byte ptr [esi + 018h], dl
mov dl, byte ptr [esp + 028h]
mov byte ptr [esi + 019h], dl
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 020h], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi + 024h], edx
mov dl, byte ptr [esp + 034h]
mov byte ptr [esi + 036h], dl
mov edx, dword ptr [esp + 020h]
cmp edx, ecx
mov dword ptr [esp + 014h], ecx
mov dword ptr [esi + 02Ch], ecx
mov dword ptr [esi + 030h], ecx
mov byte ptr [esi + 034h], cl
mov byte ptr [esi + 035h], 1
mov dword ptr [esi + 038h], ecx
je short loc_69142e
mov edi, dword ptr [edx]
mov dword ptr [esi + 0Ch], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 010h], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 014h], edx
loc_69142e:
mov edx, dword ptr [eax]
cmp edx, ecx
je short loc_691443
or dword ptr [edx + 01Ch], 0400h
mov ecx, dword ptr [eax]
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_691443:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
