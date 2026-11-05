.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN28CTaskUtilityLineUpPedWithCarD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CVehicle19ClearGettingInFlagsEh:near
extern _ZTV20CTaskComplexEnterCar:byte
extern _ZdlPv:near
extern _eh_handler_63dfa0:near
public _ZN20CTaskComplexEnterCarD2Ev
public loc_63dfdc
public loc_63dff4
public loc_63e011
.text segment byte public use32 'CODE'
_ZN20CTaskComplexEnterCarD2Ev:
push -1
push offset _eh_handler_63dfa0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV20CTaskComplexEnterCar
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea edi, [esi + 0Ch]
mov dword ptr [esp + 014h], 0
je short loc_63dfdc
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63dfdc:
push ebx
mov ebx, dword ptr [esi + 038h]
test ebx, ebx
je short loc_63dff4
mov ecx, ebx
call near ptr _ZN28CTaskUtilityLineUpPedWithCarD2Ev
push ebx
call near ptr _ZdlPv
add esp, 4
loc_63dff4:
mov eax, dword ptr [edi]
test eax, eax
pop ebx
je short loc_63e011
mov cl, byte ptr [esi + 028h]
sub byte ptr [eax + 0485h], cl
mov ecx, dword ptr [edi]
xor edx, edx
mov dl, byte ptr [esi + 044h]
push edx
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
loc_63e011:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
