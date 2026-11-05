.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGangHasslePed__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b99f0:near
public sub_4b99f0
public loc_4b9a6a
public loc_4b9a82
public loc_4b9a89
.text segment byte public use32 'CODE'
sub_4b99f0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b99f0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [eax + 014h]
test esi, esi
push edi
mov edi, ecx
je short loc_4b9a89
movsx eax, word ptr [eax + 0Eh]
cmp eax, 0C8h
je short loc_4b9a82
cmp eax, 04BCh
jne short loc_4b9a89
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4b9a6a
push 07530h
push 02710h
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexGangHasslePed__ctor
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4b9a6a:
xor eax, eax
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4b9a82:
mov dword ptr [edi + 024h], 0
loc_4b9a89:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
