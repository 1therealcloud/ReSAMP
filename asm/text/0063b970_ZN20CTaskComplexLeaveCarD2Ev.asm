.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN28CTaskUtilityLineUpPedWithCarD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CVehicle20ClearGettingOutFlagsEh:near
extern _ZTV20CTaskComplexLeaveCar:byte
extern _ZdlPv:near
extern _eh_handler_63b970:near
public _ZN20CTaskComplexLeaveCarD2Ev
public loc_63b9c4
public loc_63b9db
.text segment byte public use32 'CODE'
_ZN20CTaskComplexLeaveCarD2Ev:
push -1
push offset _eh_handler_63b970
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV20CTaskComplexLeaveCar
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea edi, [esi + 0Ch]
mov dword ptr [esp + 014h], 0
je short loc_63b9c4
xor eax, eax
mov al, byte ptr [esi + 020h]
push eax
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
mov eax, dword ptr [edi]
mov cl, byte ptr [esi + 021h]
sub byte ptr [eax + 0485h], cl
mov ecx, dword ptr [edi]
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63b9c4:
mov edi, dword ptr [esi + 01Ch]
test edi, edi
je short loc_63b9db
mov ecx, edi
call near ptr _ZN28CTaskUtilityLineUpPedWithCarD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
loc_63b9db:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
