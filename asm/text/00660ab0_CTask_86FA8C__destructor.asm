.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86FA8C:byte
extern _eh_handler_660ab0:near
extern aGangs:byte
public _CTask_86FA8C__destructor
public loc_660af9
public loc_660b09
.text segment byte public use32 'CODE'
_CTask_86FA8C__destructor:
push -1
push offset _eh_handler_660ab0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86FA8C
mov al, byte ptr [esi + 015h]
test al, al
mov dword ptr [esp + 010h], 0
je short loc_660af9
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 8
mov byte ptr [esi + 015h], 0
loc_660af9:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
je short loc_660b09
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_660b09:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
