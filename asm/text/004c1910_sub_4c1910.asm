.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveSeekEntity__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4c1910:near
extern unk_859e30:byte
extern unk_859e34:byte
extern unk_85bacc:byte
public sub_4c1910
public loc_4c197b
public loc_4c197d
public loc_4c1980
.text segment byte public use32 'CODE'
sub_4c1910:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4c1910
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [eax + 0Ch]
test esi, esi
push edi
mov edi, ecx
je short loc_4c1980
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4c197b
mov ecx, dword ptr ds:[unk_859e34]
mov edx, dword ptr ds:[unk_859e30]
push 1
push 1
push ecx
mov ecx, dword ptr ds:[unk_85bacc]
push edx
push ecx
push 03E8h
push 07530h
push esi
mov ecx, eax
call near ptr CTaskComplexMoveSeekEntity__ctor
jmp short loc_4c197d
loc_4c197b:
xor eax, eax
loc_4c197d:
mov dword ptr [edi + 024h], eax
loc_4c1980:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
