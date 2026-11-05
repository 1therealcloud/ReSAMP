.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86F938:byte
extern _eh_handler_65ebb0:near
extern aGangs:byte
public CTask_86F938__destructor
public loc_65ebeb
public loc_65ec0c
.text segment byte public use32 'CODE'
CTask_86F938__destructor:
push -1
push offset _eh_handler_65ebb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86F938
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
mov dword ptr [esp + 010h], 0
je short loc_65ebeb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_65ebeb:
test byte ptr [esi + 03Dh], 1
je short loc_65ec0c
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
mov al, byte ptr [esi + 03Dh]
add esp, 8
and al, 0FEh
mov byte ptr [esi + 03Dh], al
loc_65ec0c:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
