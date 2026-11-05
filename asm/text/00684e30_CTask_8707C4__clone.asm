.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8707C4__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_684e30:near
public CTask_8707C4__clone
public loc_684eb7
.text segment byte public use32 'CODE'
CTask_8707C4__clone:
push -1
push offset _eh_handler_684e30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 078h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_684eb7
sub esp, 0Ch
mov edx, esp
lea ecx, [esi + 040h]
mov edi, dword ptr [ecx]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
xor edx, edx
mov dl, byte ptr [esi + 075h]
xor ecx, ecx
mov cl, byte ptr [esi + 074h]
add esi, 014h
push edx
movsx edx, byte ptr [esi + 047h]
push ecx
mov ecx, dword ptr [esi + 028h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 044h]
push ecx
mov ecx, dword ptr [esi + 024h]
push edx
push ecx
push esi
mov ecx, eax
call near ptr CTask_8707C4__constructor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret
loc_684eb7:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
