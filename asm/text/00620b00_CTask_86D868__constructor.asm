.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_620b00:near
extern _vmt_CTask_86D868:byte
public _CTask_86D868__constructor
public loc_620b64
.text segment byte public use32 'CODE'
_CTask_86D868__constructor:
push -1
push offset _eh_handler_620b00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi + 018h], edi
mov edi, dword ptr [esp + 028h]
xor edx, edx
cmp ecx, edx
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 01Ch], edi
mov edi, dword ptr [esp + 02Ch]
lea eax, [esi + 014h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset _vmt_CTask_86D868
mov byte ptr [esi + 0Ch], dl
mov byte ptr [esi + 0Dh], dl
mov dword ptr [eax], ecx
mov dword ptr [esi + 020h], edi
je short loc_620b64
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_620b64:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
