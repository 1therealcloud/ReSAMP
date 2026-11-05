.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleStandStill@@6B@:byte
extern ??_7CTaskSimpleWaitUntilAreaCodesMatch@@6B@:byte
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_6355e0:near
public ??1CTaskSimpleWaitUntilAreaCodesMatch@@UAE@XZ
public loc_63561b
.text segment byte public use32 'CODE'
??1CTaskSimpleWaitUntilAreaCodesMatch@@UAE@XZ:
push -1
push offset _eh_handler_6355e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset ??_7CTaskSimpleWaitUntilAreaCodesMatch@@6B@
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
lea eax, [esi + 020h]
mov dword ptr [esp + 010h], 0
je short loc_63561b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63561b:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr [esi], offset ??_7CTaskSimpleStandStill@@6B@
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
