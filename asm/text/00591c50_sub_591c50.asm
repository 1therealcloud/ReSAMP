.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern sub_591680:near
extern unk_858b14:byte
public sub_591c50
public loc_591c65
public loc_591cfa
.text segment byte public use32 'CODE'
sub_591c50:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 010h], 0
loc_591c65:
mov eax, dword ptr [esi + 014h]
movzx ecx, byte ptr [eax + 2]
sub ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 014h]
call near ptr __ftol2
mov edx, dword ptr [esi + 014h]
mov edi, eax
movzx eax, byte ptr [edx + 3]
sub eax, ebp
mov dword ptr [esp + 014h], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 014h]
call near ptr __ftol2
mov ecx, dword ptr [esp + 01Ch]
push 1
push ebp
push ecx
mov ebx, eax
push ebx
push edi
mov ecx, esi
call near ptr sub_591680
test al, al
jne short loc_591cfa
mov eax, dword ptr [esp + 010h]
inc eax
cmp eax, 064h
mov dword ptr [esp + 010h], eax
jl near ptr loc_591c65
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 8
ret 010h
loc_591cfa:
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx], edi
pop edi
pop esi
mov dword ptr [eax], ebx
pop ebp
mov al, 1
pop ebx
add esp, 8
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
