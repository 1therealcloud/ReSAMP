.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern sub_59d190:near
extern unk_858b3c:byte
extern unk_858c7c:byte
public sub_59d570
public loc_59d590
public loc_59d658
public loc_59d726
public loc_59d728
public loc_59d7e8
.text segment byte public use32 'CODE'
sub_59d570:
sub esp, 020h
push ebx
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 4]
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 020h], ebx
jle near ptr loc_59d7e8
push esi
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_59d590:
mov edi, dword ptr [ebp + 8]
mov esi, dword ptr [esp + 034h]
add edi, ebx
mov ecx, 010h
rep movsd
mov eax, dword ptr [ebp + 8]
add eax, ebx
push eax
mov ecx, ebp
call near ptr sub_59d190
mov eax, dword ptr [esp + 038h]
test eax, eax
fld dword ptr [esp + 03Ch]
jne near ptr loc_59d658
fchs
fst dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
call near ptr _rand
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 014h]
fmul st(0), st(1)
fadd dword ptr [esp + 014h]
fstp dword ptr [ecx + ebx*1 + 040h]
fstp st(0)
call near ptr _rand
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
mov eax, dword ptr [ebp + 8]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 018h]
fmul st(0), st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [eax + ebx*1 + 044h]
fstp st(0)
call near ptr _rand
mov edx, dword ptr [ebp + 8]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 01Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 01Ch]
fstp dword ptr [edx + ebx*1 + 048h]
jmp near ptr loc_59d726
loc_59d658:
mov ecx, dword ptr [ebp + 8]
fcomp dword ptr ds:[fZero]
lea edx, [ecx + ebx*1 + 040h]
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
fnstsw ax
test ah, 044h
jnp near ptr loc_59d728
fld dword ptr [esp + 03Ch]
fchs
fst dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
call near ptr _rand
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
lea eax, [ecx + ebx*1 + 040h]
mov dword ptr [esp + 020h], edx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 014h]
fmul st(0), st(1)
fadd dword ptr [eax]
fadd dword ptr [esp + 014h]
fstp dword ptr [eax]
fstp st(0)
call near ptr _rand
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
mov eax, dword ptr [ebp + 8]
lea eax, [eax + ebx*1 + 044h]
mov dword ptr [esp + 024h], ecx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 020h]
fmul st(0), st(1)
fadd dword ptr [eax]
fadd dword ptr [esp + 020h]
fstp dword ptr [eax]
fstp st(0)
call near ptr _rand
mov edx, dword ptr [ebp + 8]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
lea eax, [edx + ebx*1 + 048h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 024h]
fmul st(0), st(1)
fadd dword ptr [eax]
fadd dword ptr [esp + 024h]
fstp dword ptr [eax]
loc_59d726:
fstp st(0)
loc_59d728:
call near ptr _rand
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
mov eax, dword ptr [ebp + 8]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b3c]
fadd dword ptr ds:[unk_858b3c]
fstp dword ptr [eax + ebx*1 + 060h]
call near ptr _rand
mov ecx, dword ptr [ebp + 8]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [ecx + ebx*1 + 064h]
call near ptr _rand
mov edx, dword ptr [ebp + 8]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [edx + ebx*1 + 068h]
call near ptr _rand
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
mov eax, dword ptr [ebp + 8]
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [eax + ebx*1 + 06Ch]
mov ecx, dword ptr [ebp + 8]
lea eax, [ecx + ebx*1 + 064h]
push eax
push eax
call near ptr _RwV3dNormalize
fstp st(0)
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [esp + 030h]
add esp, 8
mov byte ptr [edx + ebx*1 + 04Ch], 0
mov ecx, dword ptr [ebp + 4]
inc eax
add ebx, 074h
cmp eax, ecx
mov dword ptr [esp + 028h], eax
jl near ptr loc_59d590
pop edi
pop esi
loc_59d7e8:
pop ebp
pop ebx
add esp, 020h
ret 0Ch
.text ends
end
