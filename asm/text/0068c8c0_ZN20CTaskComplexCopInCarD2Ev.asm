.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV20CTaskComplexCopInCar:byte
extern _eh_handler_68c8c0:near
public _ZN20CTaskComplexCopInCarD2Ev
public loc_68c8fb
public loc_68c90b
public loc_68c91b
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCopInCarD2Ev:
push -1
push offset _eh_handler_68c8c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV20CTaskComplexCopInCar
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_68c8fb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68c8fb:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
je short loc_68c90b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68c90b:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
je short loc_68c91b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68c91b:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
