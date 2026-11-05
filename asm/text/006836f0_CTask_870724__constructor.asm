.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_870724:byte
extern _eh_handler_6836f0:near
public CTask_870724__constructor
public loc_683752
.text segment byte public use32 'CODE'
CTask_870724__constructor:
push -1
push offset _eh_handler_6836f0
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
mov bl, byte ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 030h]
mov byte ptr [esi + 014h], bl
mov bl, byte ptr [esp + 028h]
xor edx, edx
cmp ecx, edx
mov byte ptr [esi + 015h], bl
mov bl, byte ptr [esp + 02Ch]
lea eax, [esi + 010h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esi], offset __vt__CTask_870724
mov dword ptr [eax], ecx
mov byte ptr [esi + 016h], bl
mov dword ptr [esi + 018h], edi
mov byte ptr [esi + 01Ch], dl
je short loc_683752
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_683752:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
