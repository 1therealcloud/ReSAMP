.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86E358:byte
extern _eh_handler_639350:near
public CTask_86E358__clone
public loc_6393a6
public loc_6393a8
public loc_6393c0
public loc_6393d4
public loc_6393e4
public loc_6393ea
public loc_6393f1
.text segment byte public use32 'CODE'
CTask_86E358__clone:
push -1
push offset _eh_handler_639350
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
push edi
push 01Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
xor ebp, ebp
cmp esi, ebp
mov dword ptr [esp + 01Ch], ebp
je short loc_6393a6
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTask_86E358
xor eax, eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 018h], al
jmp short loc_6393a8
loc_6393a6:
xor esi, esi
loc_6393a8:
mov eax, esi
sub eax, edi
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
lea ebx, [edi + 8]
mov dword ptr [esp + 010h], eax
jmp short loc_6393c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6393c0:
mov ecx, dword ptr [ebx]
test ecx, ecx
je short loc_6393f1
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
test ebp, ebp
jge short loc_6393ea
xor ecx, ecx
lea edx, [esi + 8]
loc_6393d4:
cmp dword ptr [edx], 0
je short loc_6393e4
inc ecx
add edx, 4
cmp ecx, 4
jl short loc_6393d4
jmp short loc_6393f1
loc_6393e4:
mov dword ptr [esi + ecx*4 + 8], eax
jmp short loc_6393f1
loc_6393ea:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx + ebx*1], eax
loc_6393f1:
inc ebp
add ebx, 4
cmp ebp, 4
jl short loc_6393c0
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
