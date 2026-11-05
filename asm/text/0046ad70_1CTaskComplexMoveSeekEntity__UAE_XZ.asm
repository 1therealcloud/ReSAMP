.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CEntitySeekPosCalculator@@6B@:byte
extern ??_7CTaskComplexMoveSeekEntity@@6B@:byte
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_46ad70:near
public ??1CTaskComplexMoveSeekEntity@@UAE@XZ
public loc_46adab
.text segment byte public use32 'CODE'
??1CTaskComplexMoveSeekEntity@@UAE@XZ:
push -1
push offset _eh_handler_46ad70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset ??_7CTaskComplexMoveSeekEntity@@6B@
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 1
je short loc_46adab
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_46adab:
mov ecx, esi
mov dword ptr [esi + 040h], offset ??_7CEntitySeekPosCalculator@@6B@
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
