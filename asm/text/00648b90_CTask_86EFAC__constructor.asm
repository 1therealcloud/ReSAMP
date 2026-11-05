.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86EFAC:byte
extern _eh_handler_648b90:near
public CTask_86EFAC__constructor
public loc_648c01
public loc_648c0d
.text segment byte public use32 'CODE'
CTask_86EFAC__constructor:
push -1
push offset _eh_handler_648b90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 028h]
xor ebx, ebx
cmp ecx, ebx
mov dword ptr [esi + 01Ch], edx
mov edx, dword ptr [esp + 02Ch]
lea edi, [esi + 020h]
mov dword ptr [edi], edx
mov dl, byte ptr [esp + 030h]
lea eax, [esi + 014h]
mov dword ptr [esp + 018h], ebx
mov dword ptr [esi], offset __vt__CTask_86EFAC
mov byte ptr [esi + 8], bl
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], 0BFh
mov dword ptr [eax], ecx
mov byte ptr [esi + 024h], dl
mov dword ptr [esi + 028h], ebx
je short loc_648c01
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_648c01:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_648c0d
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_648c0d:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
