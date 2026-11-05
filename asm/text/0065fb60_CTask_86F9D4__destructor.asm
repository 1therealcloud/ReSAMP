.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86F9D4:byte
extern _eh_handler_65fb60:near
extern aGangs:byte
extern dummy_6D3B30:near
public CTask_86F9D4__destructor
public loc_65fba6
public loc_65fbb2
public loc_65fbc2
public loc_65fbe0
.text segment byte public use32 'CODE'
CTask_86F9D4__destructor:
push -1
push offset _eh_handler_65fb60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset __vt__CTask_86F9D4
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea edi, [esi + 010h]
mov dword ptr [esp + 014h], 0
je short loc_65fbb2
mov eax, dword ptr [esi + 014h]
cmp eax, -1
jle short loc_65fba6
push 0
push eax
call near ptr dummy_6D3B30
loc_65fba6:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_65fbb2
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_65fbb2:
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
lea eax, [esi + 034h]
je short loc_65fbc2
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_65fbc2:
mov al, byte ptr [esi + 030h]
test al, al
je short loc_65fbe0
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 8
mov byte ptr [esi + 030h], 0
loc_65fbe0:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
