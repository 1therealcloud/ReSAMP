.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskComplexCarDriveMission:byte
extern _eh_handler_63ccc0:near
public CTaskComplexCarDriveMission__dtor
public loc_63ccfb
.text segment byte public use32 'CODE'
CTaskComplexCarDriveMission__dtor:
push -1
push offset _eh_handler_63ccc0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskComplexCarDriveMission
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
lea eax, [esi + 024h]
mov dword ptr [esp + 010h], 0
je short loc_63ccfb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63ccfb:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexCarDriveD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
