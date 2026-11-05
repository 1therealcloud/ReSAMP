.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _Z22GetPedAttractorManagerv:near
extern _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed:near
extern sub_5ec500:near
extern sub_5ec850:near
public CTaskComplexUseEffectRunning__m28
public loc_6325d1
public loc_6325e3
.text segment byte public use32 'CODE'
CTaskComplexUseEffectRunning__m28:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
cmp dword ptr [edi + 0598h], 6
mov esi, ecx
jne short loc_6325d1
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
add esp, 4
test ecx, ecx
je short loc_6325d1
push edi
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed
test al, al
je short loc_6325d1
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
je short loc_6325d1
mov ecx, dword ptr [esi + 014h]
push ecx
push edi
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ec850
pop edi
xor eax, eax
pop esi
ret 4
loc_6325d1:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
push edi
je short loc_6325e3
call near ptr sub_5ec500
pop edi
pop esi
ret 4
loc_6325e3:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 024h]
pop edi
pop esi
ret 4
db 090h
.text ends
end
