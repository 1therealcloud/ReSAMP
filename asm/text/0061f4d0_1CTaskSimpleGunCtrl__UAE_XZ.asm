.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleGunCtrl@@6B@:byte
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_61f4d0:near
public ??1CTaskSimpleGunCtrl@@UAE@XZ
public loc_61f50b
.text segment byte public use32 'CODE'
??1CTaskSimpleGunCtrl@@UAE@XZ:
push -1
push offset _eh_handler_61f4d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset ??_7CTaskSimpleGunCtrl@@6B@
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_61f50b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_61f50b:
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
