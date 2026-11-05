.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86DB48:byte
extern _eh_handler_633a90:near
extern g_ikChainMan:byte
extern sub_618170:near
public CTask_86DB48__destructor
public loc_633acd
public loc_633add
.text segment byte public use32 'CODE'
CTask_86DB48__destructor:
push -1
push offset _eh_handler_633a90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86DB48
mov eax, dword ptr [esi + 010h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_633acd
push eax
mov ecx, offset g_ikChainMan
call near ptr sub_618170
loc_633acd:
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
lea eax, [esi + 028h]
je short loc_633add
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_633add:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
