.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskSimpleSetPedAsAutoDriver:byte
extern _eh_handler_648fc0:near
public CTaskSimpleSetPedAsAutoDriver__dtor
public loc_648ffb
.text segment byte public use32 'CODE'
CTaskSimpleSetPedAsAutoDriver__dtor:
push -1
push offset _eh_handler_648fc0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskSimpleSetPedAsAutoDriver
mov ecx, dword ptr [esi + 8]
test ecx, ecx
lea eax, [esi + 8]
mov dword ptr [esp + 010h], 0
je short loc_648ffb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_648ffb:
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
