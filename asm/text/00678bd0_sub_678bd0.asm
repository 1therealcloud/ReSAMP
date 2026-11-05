.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleFall:byte
extern _eh_handler_678bd0:near
public sub_678bd0
public loc_678c00
public loc_678c02
public loc_678c16
.text segment byte public use32 'CODE'
sub_678bd0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_678bd0
push eax
mov dword ptr fs:[0], esp
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
cmp ecx, 0CFh
je short loc_678c16
cmp ecx, 0516h
jne short loc_678c02
loc_678c00:
xor eax, eax
loc_678c02:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_678c16:
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 01Ch], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_678c00
mov ebp, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 0Ch]
mov eax, 05F5E0FFh
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 010h], ebp
pop edi
mov dword ptr [esi], offset __vt__CTaskSimpleFall
mov byte ptr [esi + 8], 0
mov dword ptr [esi + 014h], 0
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
