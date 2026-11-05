.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleGetUp:byte
extern _eh_handler_678170:near
public sub_678170
public loc_6781a4
public loc_6781a6
public loc_6781b9
public loc_6781fc
.text segment byte public use32 'CODE'
sub_678170:
mov eax, dword ptr fs:[0]
mov ecx, dword ptr [esp + 4]
push -1
push offset _eh_handler_678170
push eax
mov dword ptr fs:[0], esp
push ebx
xor ebx, ebx
xor eax, eax
sub ecx, 0CBh
push esi
je short loc_6781fc
sub ecx, 2
je short loc_6781b9
sub ecx, 0449h
jne short loc_6781a6
loc_6781a4:
xor eax, eax
loc_6781a6:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6781b9:
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
cmp esi, ebx
mov dword ptr [esp + 010h], ebx
je short loc_6781a4
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTaskSimpleGetUp
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], bl
mov dword ptr [esi + 0Ch], ebx
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6781fc:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov dword ptr [esp + 010h], 1
je short loc_6781a4
push 041000000h
push ebx
push ebx
push ebx
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
