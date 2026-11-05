.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__dtor:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskComplexFleeShooting:byte
extern _eh_handler_65c9a0:near
public CTaskComplexFleeShooting__dtor
public loc_65c9db
.text segment byte public use32 'CODE'
CTaskComplexFleeShooting__dtor:
push -1
push offset _eh_handler_65c9a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskComplexFleeShooting
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_65c9db
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_65c9db:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr CTaskComplexSmartFleeEntity__dtor
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
