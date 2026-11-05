.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __ftol2:near
extern __vt__CTask_86F294:byte
extern _eh_handler_6539a0:near
extern unk_86f118:byte
public CTask_86F294__constructor
public loc_6539fc
.text segment byte public use32 'CODE'
CTask_86F294__constructor:
push -1
push offset _eh_handler_6539a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 020h]
lea edi, [esi + 0Ch]
mov dword ptr [esi + 010h], eax
mov dword ptr [esi], offset __vt__CTask_86F294
mov dword ptr [edi], ebx
fld dword ptr ds:[unk_86f118]
mov dword ptr [esp + 018h], 0
call near ptr __ftol2
test ebx, ebx
mov dword ptr [esi + 018h], eax
je short loc_6539fc
push edi
mov ecx, ebx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6539fc:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
