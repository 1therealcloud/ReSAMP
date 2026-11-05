.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV15CTaskSimpleSwim:byte
extern _eh_handler_688930:near
public _ZN15CTaskSimpleSwimC2EPK7CVectorP4CPed
public loc_6889bc
public loc_6889c6
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwimC2EPK7CVectorP4CPed:
push -1
push offset _eh_handler_688930
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
xor ebx, ebx
cmp edx, ebx
mov dword ptr [esi], offset _ZTV15CTaskSimpleSwim
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], bl
mov dword ptr [esi + 010h], 0BF800000h
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ebx
lea eax, [esi + 020h]
mov dword ptr [esp + 014h], ebx
mov dword ptr [eax], ecx
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 034h], ebx
mov dword ptr [esi + 038h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 058h], ebx
mov word ptr [esi + 0Ah], bx
mov dword ptr [esi + 0Ch], 0BFh
je short loc_6889bc
push edi
mov edi, dword ptr [edx]
mov dword ptr [esi + 014h], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 018h], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 01Ch], edx
pop edi
loc_6889bc:
cmp ecx, ebx
je short loc_6889c6
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6889c6:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 05Ch], ebx
mov byte ptr [esi + 060h], bl
mov dword ptr [esi + 050h], ebx
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
