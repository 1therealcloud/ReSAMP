.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
public _ZN7CObject8TeleportE7CVectorh
public loc_5a17e0
public loc_5a17f5
public loc_5a1823
public loc_5a182b
.text segment byte public use32 'CODE'
_ZN7CObject8TeleportE7CVectorh:
push esi
mov esi, ecx
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
je short loc_5a17e0
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 038h], edx
jmp short loc_5a17f5
loc_5a17e0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
loc_5a17f5:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_5a182b
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_5a1823
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
pop esi
ret 010h
loc_5a1823:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_5a182b:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
pop esi
ret 010h
db 090h
.text ends
end
