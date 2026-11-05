.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskComplexGangHasslePed:byte
extern _eh_handler_65ff60:near
extern aGangs:byte
public CTaskComplexGangHasslePed__dtor
public loc_65ff9b
public loc_65ffb9
.text segment byte public use32 'CODE'
CTaskComplexGangHasslePed__dtor:
push -1
push offset _eh_handler_65ff60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskComplexGangHasslePed
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_65ff9b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_65ff9b:
mov al, byte ptr [esi + 01Ch]
test al, al
je short loc_65ffb9
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 8
mov byte ptr [esi + 01Ch], 0
loc_65ffb9:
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
