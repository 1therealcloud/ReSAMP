.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86F364__constructor:near
extern CheckTaskGoToPOINT:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b92b0:near
extern sub_4ace80:near
public sub_4b92b0
public loc_4b9326
public loc_4b9328
public loc_4b932b
.text segment byte public use32 'CODE'
sub_4b92b0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b92b0
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
test esi, esi
push edi
mov ebp, ecx
je short loc_4b932b
push esi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_4b932b
mov ecx, dword ptr [esp + 020h]
movsx edi, word ptr [ecx + 0Eh]
cmp edi, 1
lea ebx, [esi + 0Ch]
je short loc_4b932b
mov eax, dword ptr [ebp]
mov esi, dword ptr [ecx + 014h]
push eax
call near ptr sub_4ace80
test esi, esi
je short loc_4b932b
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_4b9326
push esi
push ebx
push edi
mov ecx, eax
call near ptr CTask_86F364__constructor
jmp short loc_4b9328
loc_4b9326:
xor eax, eax
loc_4b9328:
mov dword ptr [ebp + 024h], eax
loc_4b932b:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
.text ends
end
