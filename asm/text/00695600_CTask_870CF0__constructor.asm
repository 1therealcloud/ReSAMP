.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_870CF0:byte
extern _eh_handler_695600:near
extern unk_86f8f8:byte
public CTask_870CF0__constructor
public loc_695673
.text segment byte public use32 'CODE'
CTask_870CF0__constructor:
push -1
push offset _eh_handler_695600
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 020h]
xor eax, eax
lea edx, [esi + 0Ch]
mov dword ptr [esi], offset __vt__CTask_870CF0
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 020h], al
mov byte ptr [esi + 021h], al
mov dword ptr [esi + 024h], offset unk_86f8f8
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], eax
mov ecx, dword ptr [edx]
cmp ecx, eax
mov byte ptr [esp + 010h], 1
je short loc_695673
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_695673:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
