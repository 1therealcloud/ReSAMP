.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fZero:byte
extern sub_713760:near
extern unk_858b34:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c6c158:byte
extern unk_c6c2b8:byte
extern unk_c6d314:byte
extern unk_c6d320:byte
extern unk_c6d898:byte
extern unk_c6de10:byte
extern unk_c6e388:byte
extern unk_c6e38c:byte
extern unk_c6e390:byte
extern unk_c6e394:byte
extern unk_c812fc:byte
public sub_716b10
public loc_716b38
public loc_716b3d
public loc_716b80
public loc_716c1c
public loc_716c29
public loc_716c32
public loc_716c64
public loc_716c77
public loc_716c89
.text segment byte public use32 'CODE'
sub_716b10:
fld dword ptr ds:[unk_c812fc]
sub esp, 018h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_716c89
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_716b38
add eax, 030h
jmp short loc_716b3d
loc_716b38:
mov eax, offset unk_b6f02c
loc_716b3d:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr ds:[unk_c6e388]
mov dword ptr [esp + 8], edx
mov edx, dword ptr ds:[unk_c6e38c]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr ds:[unk_c6e390]
push edi
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
xor edi, edi
mov esi, offset unk_c6c2b8
jmp short loc_716b80
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_716b80:
fld dword ptr [esi]
mov al, byte ptr [edi + unk_c6c158]
test al, al
fsub dword ptr [esp + 8]
fld dword ptr [esi + 4]
fsub dword ptr [esp + 0Ch]
fld dword ptr [esi + 8]
fsub dword ptr [esp + 010h]
je near ptr loc_716c64
fld dword ptr [esp + 014h]
fmul dword ptr [edi*4 + unk_c6e394]
fadd dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [esp + 018h]
fmul dword ptr [edi*4 + unk_c6e394]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
jne short loc_716c32
fld dword ptr [edi*4 + unk_c6d898]
fsub dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fst dword ptr [edi*4 + unk_c6d898]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_716c77
cmp esi, offset unk_c6c2b8
mov eax, edi
jge short loc_716c1c
xor eax, eax
mov byte ptr [eax + unk_c6c158], al
jmp short loc_716c77
loc_716c1c:
cmp esi, offset unk_c6d314
jle short loc_716c29
mov eax, 015Dh
loc_716c29:
mov byte ptr [eax + unk_c6c158], 0
jmp short loc_716c77
loc_716c32:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fadd dword ptr [edi*4 + unk_c6d898]
fst dword ptr [edi*4 + unk_c6d898]
fcomp dword ptr [edi*4 + unk_c6de10]
fnstsw ax
test ah, 041h
jne short loc_716c77
mov ecx, dword ptr [edi*4 + unk_c6de10]
mov dword ptr [edi*4 + unk_c6d898], ecx
jmp short loc_716c77
loc_716c64:
fstp st(0)
lea edx, [esp + 8]
fstp st(0)
push edx
fstp st(0)
call near ptr sub_713760
add esp, 4
loc_716c77:
add esi, 0Ch
inc edi
cmp esi, offset unk_c6d320
jl near ptr loc_716b80
pop edi
pop esi
loc_716c89:
add esp, 018h
ret
db 090h,090h,090h
.text ends
end
