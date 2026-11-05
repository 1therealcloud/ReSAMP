.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86DB48:byte
extern _eh_handler_6339c0:near
public CTask_86DB48__constructor
public loc_633a68
public loc_633a6b
.text segment byte public use32 'CODE'
CTask_86DB48__constructor:
push -1
push offset _eh_handler_6339c0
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
mov eax, dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 054h]
mov dx, word ptr [esp + 024h]
mov edi, dword ptr [esp + 040h]
mov word ptr [esi + 018h], dx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 028h]
lea eax, [esi + 01Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dx, word ptr [esp + 034h]
mov word ptr [esi + 016h], dx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esi + 02Ch], edx
lea edx, [esi + 030h]
mov dword ptr [edx], edi
mov edi, dword ptr [esp + 044h]
mov dword ptr [edx + 4], edi
mov edi, dword ptr [esp + 048h]
xor ebx, ebx
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 038h]
cmp ecx, ebx
mov dword ptr [edx + 8], edi
mov edx, dword ptr [esp + 04Ch]
lea eax, [esi + 028h]
mov dword ptr [esp + 018h], ebx
mov dword ptr [esi], offset __vt__CTask_86DB48
mov dword ptr [esi + 010h], ebx
mov dword ptr [eax], ecx
mov dword ptr [esi + 03Ch], edx
je short loc_633a68
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov byte ptr [esi + 040h], 1
jmp short loc_633a6b
loc_633a68:
mov byte ptr [esi + 040h], bl
loc_633a6b:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 054h], ebx
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 038h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
