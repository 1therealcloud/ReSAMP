.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
public sub_591b20
public loc_591b31
public loc_591bad
public loc_591bb2
.text segment byte public use32 'CODE'
sub_591b20:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 014h]
movzx edx, byte ptr [eax + 2]
loc_591b31:
mov dword ptr [esp + 0Ch], edx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 0Ch]
call near ptr __ftol2
mov ecx, dword ptr [edi + 014h]
movzx edx, byte ptr [ecx + 3]
mov esi, eax
mov dword ptr [esp + 0Ch], edx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 0Ch]
call near ptr __ftol2
mov ecx, dword ptr [edi + 014h]
movzx edx, byte ptr [ecx + 2]
cmp esi, edx
jge short loc_591bad
movzx ecx, byte ptr [ecx + 3]
cmp eax, ecx
jge short loc_591bad
test esi, esi
jl short loc_591bad
test eax, eax
jl short loc_591bad
mov ecx, esi
imul ecx, ecx, 01Eh
add ecx, eax
movzx ecx, byte ptr [ecx + edi*1 + 068h]
jmp short loc_591bb2
loc_591bad:
mov ecx, 1
loc_591bb2:
cmp ecx, ebx
jne near ptr loc_591b31
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
pop edi
mov dword ptr [edx], esi
pop esi
mov dword ptr [ecx], eax
pop ebx
pop ecx
ret 0Ch
db 090h,090h,090h
.text ends
end
