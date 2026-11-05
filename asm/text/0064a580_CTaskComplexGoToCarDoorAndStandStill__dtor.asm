.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutedlEPv:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskComplexGoToCarDoorAndStandStill:byte
extern _eh_handler_64a580:near
public CTaskComplexGoToCarDoorAndStandStill__dtor
public loc_64a5bb
public loc_64a5cb
.text segment byte public use32 'CODE'
CTaskComplexGoToCarDoorAndStandStill__dtor:
push -1
push offset _eh_handler_64a580
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskComplexGoToCarDoorAndStandStill
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_64a5bb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_64a5bb:
mov eax, dword ptr [esi + 04Ch]
test eax, eax
je short loc_64a5cb
push eax
call near ptr _ZN11CPointRoutedlEPv
add esp, 4
loc_64a5cb:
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
