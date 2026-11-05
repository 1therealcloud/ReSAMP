.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_85862c:byte
extern unk_8d3940:byte
extern unk_8d3944:byte
extern unk_8d3948:byte
extern unk_8d394c:byte
extern unk_c279a4:byte
extern unk_c279ac:byte
extern unk_c279cc:byte
public _sub_6F0F50
public loc_6f0f75
public loc_6f0f90
public loc_6f1009
public loc_6f101e
public loc_6f103f
public loc_6f1042
public loc_6f1049
public loc_6f1060
public loc_6f1069
public loc_6f10ab
.text segment byte public use32 'CODE'
_sub_6F0F50:
movsx ecx, word ptr [esp + 014h]
mov al, byte ptr [esp + 018h]
shl ecx, 1
test al, al
je near ptr loc_6f1009
mov word ptr [ecx + unk_c279a4], 0
mov word ptr [ecx + unk_c279ac], 8
loc_6f0f75:
mov edx, dword ptr [esp + 010h]
push esi
xor esi, esi
cmp word ptr [edx + 0644h], si
push edi
jbe near ptr loc_6f1060
xor eax, eax
mov dword ptr [esp + 020h], eax
loc_6f0f90:
fld dword ptr ds:[unk_8d3940]
fsub dword ptr [edx + eax*4 + 0748h]
fmul dword ptr ds:[unk_8d3948]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_8d3944]
faddp st(1), st(0)
fld st(0)
fmulp st(1), st(0)
fld dword ptr [edx + eax*8 + 0648h]
fsub dword ptr [esp + 0Ch]
fld dword ptr [edx + eax*8 + 064Ch]
fsub dword ptr [esp + 010h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcom st(1)
fnstsw ax
test ah, 5
jnp near ptr loc_6f1069
fsubrp st(1), st(0)
fcom dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne short loc_6f101e
mov ax, word ptr [ecx + unk_c279ac]
fstp st(0)
db 066h,03Dh,03h,00h ; cmp ax, 3
jle short loc_6f103f
mov eax, 3
jmp short loc_6f1042
loc_6f1009:
cmp word ptr [ecx + unk_c279a4], 0
jle near ptr loc_6f0f75
fld dword ptr ds:[fZero]
ret
loc_6f101e:
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
jne short loc_6f1049
mov ax, word ptr [ecx + unk_c279ac]
db 066h,03Dh,02h,00h ; cmp ax, 2
jle short loc_6f103f
mov eax, 2
jmp short loc_6f1042
loc_6f103f:
movsx eax, ax
loc_6f1042:
mov word ptr [ecx + unk_c279ac], ax
loc_6f1049:
movzx edi, word ptr [edx + 0644h]
inc esi
movsx eax, si
cmp eax, edi
mov dword ptr [esp + 020h], eax
jl near ptr loc_6f0f90
loc_6f1060:
fld dword ptr ds:[fZero]
pop edi
pop esi
ret
loc_6f1069:
fdivrp st(1), st(0)
movsx eax, si
mov word ptr [ecx + unk_c279ac], 0
fsqrt
fmul dword ptr ds:[unk_8d394c]
fld dword ptr ds:[unk_8d3940]
fsub dword ptr [edx + eax*4 + 0748h]
fmul dword ptr ds:[unk_c279cc]
faddp st(1), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6f10ab
fstp st(0)
fld dword ptr ds:[fOne]
loc_6f10ab:
fsubr dword ptr ds:[fOne]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
