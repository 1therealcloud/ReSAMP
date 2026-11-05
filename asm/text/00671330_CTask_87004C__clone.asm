.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_87004C__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_671330:near
public CTask_87004C__clone
public loc_671393
public loc_671395
.text segment byte public use32 'CODE'
CTask_87004C__clone:
push -1
push offset _eh_handler_671330
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 058h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_671393
mov edx, dword ptr [esi + 024h]
xor ecx, ecx
mov cl, byte ptr [esi + 054h]
push 1
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_87004C__constructor
jmp short loc_671395
loc_671393:
xor eax, eax
loc_671395:
lea edx, [esi + 044h]
mov edi, dword ptr [edx]
lea ecx, [eax + 044h]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 050h]
mov dword ptr [eax + 050h], ecx
mov dl, byte ptr [esi + 054h]
mov cl, byte ptr [eax + 054h]
xor dl, cl
and dl, 8
xor cl, dl
mov byte ptr [eax + 054h], cl
fld dword ptr [esi + 020h]
fstp dword ptr [eax + 020h]
mov ecx, dword ptr [esi + 050h]
mov dword ptr [eax + 050h], ecx
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
