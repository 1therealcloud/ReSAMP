.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleFightCtrl@@6B@:byte
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_61dca0:near
public ??1CTaskSimpleFightCtrl@@UAE@XZ
public loc_61dcdb
.text segment byte public use32 'CODE'
??1CTaskSimpleFightCtrl@@UAE@XZ:
push -1
push offset _eh_handler_61dca0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset ??_7CTaskSimpleFightCtrl@@6B@
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_61dcdb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_61dcdb:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
