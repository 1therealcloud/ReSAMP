.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_83365f:near
extern unk_88d630:byte
extern unk_88d638:byte
extern unk_88d640:byte
extern unk_88d648:byte
extern unk_88d650:byte
extern unk_88d658:byte
extern unk_c9abfc:byte
public unknown_libname_92
public unknown_libname_93
public unknown_libname_94
public unknown_libname_95
public unknown_libname_96
public unknown_libname_97
public unknown_libname_98
public unknown_libname_99
public unknown_libname_100
public unknown_libname_101
.text segment byte public use32 'CODE'
unknown_libname_92:
cmp dword ptr ds:[unk_c9abfc], 0
jne short unknown_libname_94
fst qword ptr [ebp - 02D0h]
mov al, byte ptr [ebp - 090h]
or al, al
je short unknown_libname_93
cmp al, 0FFh
je short unknown_libname_96
cmp al, 0FEh
je short unknown_libname_95
or al, al
je short unknown_libname_94
movsx eax, al
mov dword ptr [ebp - 08Eh], eax
jmp near ptr unknown_libname_99
unknown_libname_93:
mov ax, word ptr [ebp - 0A4h]
and ax, 020h
jne short unknown_libname_94
wait
fnstsw ax
and ax, 020h
je short unknown_libname_94
mov dword ptr [ebp - 08Eh], 8
jmp near ptr unknown_libname_99
unknown_libname_94:
fldcw word ptr [ebp - 0A4h]
wait
ret
unknown_libname_95:
mov ax, word ptr [ebp - 02CAh]
and ax, 07FF0h
or ax, ax
je short unknown_libname_97
cmp ax, 07FF0h
je short unknown_libname_98
jmp short unknown_libname_93
unknown_libname_96:
mov ax, word ptr [ebp - 02CAh]
and ax, 07FF0h
cmp ax, 07FF0h
je short unknown_libname_98
jmp short unknown_libname_93
unknown_libname_97:
mov dword ptr [ebp - 08Eh], 4
fld qword ptr ds:[unk_88d648]
fxch st(1)
fscale
fstp st(1)
fld st(0)
fabs
fcomp qword ptr ds:[unk_88d638]
wait
fnstsw ax
sahf
jae short unknown_libname_99
fmul qword ptr ds:[unk_88d658]
jmp short unknown_libname_99
unknown_libname_98:
mov dword ptr [ebp - 08Eh], 3
fld qword ptr ds:[unk_88d640]
fxch st(1)
fscale
fstp st(1)
fld st(0)
fabs
fcomp qword ptr ds:[unk_88d630]
wait
fnstsw ax
sahf
jbe short unknown_libname_99
fmul qword ptr ds:[unk_88d650]
unknown_libname_99:
push esi
push edi
mov ebx, dword ptr [ebp - 094h]
inc ebx
mov dword ptr [ebp - 08Ah], ebx
test byte ptr [ebp - 02C8h], 1
jne short unknown_libname_100
cld
lea esi, [ebp + 8]
lea edi, [ebp - 086h]
movsd
movsd
cmp byte ptr [ebx + 0Ch], 1
je short unknown_libname_100
lea esi, [ebp + 010h]
lea edi, [ebp - 07Eh]
movsd
movsd
unknown_libname_100:
fstp qword ptr [ebp - 076h]
lea eax, [ebp - 08Eh]
lea ebx, [ebp - 0A4h]
push ebx
push eax
mov ebx, dword ptr [ebp - 094h]
mov al, byte ptr [ebx + 0Eh]
movsx eax, al
push eax
call near ptr sub_83365f
add esp, 0Ch
unknown_libname_101:
pop edi
pop esi
fld qword ptr [ebp - 076h]
jmp near ptr unknown_libname_94
.text ends
end
