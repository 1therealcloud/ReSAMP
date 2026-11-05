.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b4c:byte
extern unk_85901c:byte
extern unk_c89628:byte
extern unk_c89678:byte
extern unk_c896b9:byte
extern unk_c8a7e9:byte
public _ZN9CShotInfo10InitialiseEv
public loc_739bb0
public loc_739c04
.text segment byte public use32 'CODE'
_ZN9CShotInfo10InitialiseEv:
sub esp, 018h
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 010h], 0
mov esi, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov edi, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov eax, offset unk_c896b9
xor ecx, ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_739bb0:
mov ebp, dword ptr [esp + 01Ch]
lea ebx, [eax - 025h]
mov dword ptr [ebx], esi
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], edi
lea ebx, [eax - 019h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 020h]
mov byte ptr [eax - 1], cl
mov byte ptr [eax], cl
mov dword ptr [eax - 029h], 016h
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 024h]
mov dword ptr [eax - 0Dh], 03F800000h
mov dword ptr [eax - 9], ecx
mov dword ptr [eax - 5], ecx
add eax, 02Ch
cmp eax, offset unk_c8a7e9
mov dword ptr [ebx + 8], ebp
jl short loc_739bb0
fld dword ptr ds:[unk_85901c]
pop edi
pop esi
pop ebp
mov eax, offset unk_c89628
pop ebx
loc_739c04:
fst dword ptr [eax]
add eax, 4
cmp eax, offset unk_c89678
fadd dword ptr ds:[unk_858b4c]
jl short loc_739c04
fstp st(0)
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
