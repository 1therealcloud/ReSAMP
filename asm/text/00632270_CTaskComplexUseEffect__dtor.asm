.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskComplexUseEffect:byte
extern _eh_handler_632270:near
extern sub_5ec850:near
public CTaskComplexUseEffect__dtor
public loc_6322b7
public loc_6322c7
.text segment byte public use32 'CODE'
CTaskComplexUseEffect__dtor:
push -1
push offset _eh_handler_632270
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskComplexUseEffect
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_6322b7
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6322b7
push eax
push ecx
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ec850
loc_6322b7:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
je short loc_6322c7
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6322c7:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
