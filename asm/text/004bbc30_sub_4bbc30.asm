.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bbc30:near
extern random:near
public sub_4bbc30
public loc_4bbcaf
public loc_4bbcb1
public loc_4bbcb4
.text segment byte public use32 'CODE'
sub_4bbc30:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bbc30
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [eax + 0Ch]
mov eax, dword ptr [edi]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_4bbcb4
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_4bbcb4
cmp eax, ecx
jne short loc_4bbcb4
push 034h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_4bbcaf
push 0
push 1
push 0190h
push 064h
call near ptr random
mov ecx, dword ptr [edi]
mov edx, dword ptr [ecx + 058Ch]
add esp, 8
push eax
push 0
push edx
mov ecx, esi
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_4bbcb1
loc_4bbcaf:
xor eax, eax
loc_4bbcb1:
mov dword ptr [edi + 024h], eax
loc_4bbcb4:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
