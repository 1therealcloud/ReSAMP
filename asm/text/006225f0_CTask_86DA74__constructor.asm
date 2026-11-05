.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86DA74:byte
extern _eh_handler_6225f0:near
public CTask_86DA74__constructor
public loc_62264c
.text segment byte public use32 'CODE'
CTask_86DA74__constructor:
push -1
push offset _eh_handler_6225f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 024h]
xor edx, edx
cmp ecx, edx
mov byte ptr [esi + 8], al
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset __vt__CTask_86DA74
mov dword ptr [eax], ecx
mov dword ptr [esi + 010h], edi
mov byte ptr [esi + 014h], dl
mov byte ptr [esi + 015h], dl
mov dword ptr [esi + 018h], edx
mov dword ptr [esi + 01Ch], edx
je short loc_62264c
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_62264c:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
