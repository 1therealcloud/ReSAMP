.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN28CTaskUtilityLineUpPedWithCarD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZdlPv:near
extern __vt__CTask_86EA40:byte
extern _eh_handler_63d1a0:near
public _CTask_86EA40__destructor
public loc_63d1dc
public loc_63d1f3
.text segment byte public use32 'CODE'
_CTask_86EA40__destructor:
push -1
push offset _eh_handler_63d1a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset __vt__CTask_86EA40
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], 0
je short loc_63d1dc
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63d1dc:
mov edi, dword ptr [esi + 024h]
test edi, edi
je short loc_63d1f3
mov ecx, edi
call near ptr _ZN28CTaskUtilityLineUpPedWithCarD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
loc_63d1f3:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
