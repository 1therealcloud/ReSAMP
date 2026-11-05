.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86E778:byte
extern _eh_handler_63b320:near
public CTask_86E778__constructor
public loc_63b386
public loc_63b392
.text segment byte public use32 'CODE'
CTask_86E778__constructor:
push -1
push offset _eh_handler_63b320
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
lea edi, [esi + 010h]
mov dword ptr [edi], edx
mov dl, byte ptr [esp + 024h]
mov byte ptr [esi + 018h], dl
mov edx, dword ptr [esp + 028h]
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], 0
mov dword ptr [esi], offset __vt__CTask_86E778
mov dword ptr [eax], ecx
mov dword ptr [esi + 014h], 0
mov dword ptr [esi + 01Ch], edx
mov byte ptr [esi + 020h], 0
je short loc_63b386
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63b386:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_63b392
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63b392:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
