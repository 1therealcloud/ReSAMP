.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexUseEffect__ctor:near
extern _Z22GetPedAttractorManagerv:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b9be0:near
extern sub_5ebb00:near
public sub_4b9be0
public loc_4b9c15
public loc_4b9c5f
public loc_4b9c66
public loc_4b9c6d
.text segment byte public use32 'CODE'
sub_4b9be0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b9be0
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi]
mov ebx, dword ptr [esi + 014h]
mov ebp, ecx
push edi
mov edi, dword ptr [esi + 018h]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 01Bh
jne short loc_4b9c15
test edi, edi
je short loc_4b9c6d
loc_4b9c15:
movsx eax, word ptr [esi + 0Eh]
sub eax, 0C8h
je short loc_4b9c66
sub eax, 021h
jne short loc_4b9c6d
push edi
push ebx
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ebb00
test al, al
je short loc_4b9c66
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_4b9c5f
push edi
push ebx
mov ecx, eax
call near ptr CTaskComplexUseEffect__ctor
mov dword ptr [ebp + 024h], eax
jmp short loc_4b9c6d
loc_4b9c5f:
xor eax, eax
mov dword ptr [ebp + 024h], eax
jmp short loc_4b9c6d
loc_4b9c66:
mov dword ptr [ebp + 024h], 0
loc_4b9c6d:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
