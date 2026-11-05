.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _twoPi:byte
extern unk_858ce8:byte
extern unk_858fa0:byte
extern unk_858fe4:byte
extern unk_8595f0:byte
extern unk_862e2c:byte
extern unk_870e20:byte
extern unk_c1a318:byte
extern unk_c1a31c:byte
extern unk_c1a43c:byte
public _sub_69A620
public loc_69a663
public loc_69a66b
public loc_69a673
public loc_69a67b
public loc_69a683
public loc_69a689
public loc_69a6a0
public loc_69a6b1
public loc_69a6d1
public loc_69a6eb
public loc_69a6ee
public loc_69a736
public loc_69a74a
public loc_69a754
.text segment byte public use32 'CODE'
_sub_69A620:
sub esp, 01Ch
mov edx, dword ptr [esp + 024h]
push edi
xor eax, eax
mov dword ptr ds:[unk_c1a318], 0
mov ecx, 6
mov edi, offset unk_c1a43c
rep stosd
mov eax, dword ptr [edx + 0558h]
mov edi, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [edi]
lea ecx, [eax - 1]
cmp ecx, 3
mov dword ptr [esp + 4], eax
db 077h,027h ; ja 0x69a683
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x69a754]
dd offset loc_69a754
loc_69a663:
fld dword ptr ds:[unk_8595f0]
jmp short loc_69a689
loc_69a66b:
fld dword ptr ds:[unk_858ce8]
jmp short loc_69a689
loc_69a673:
fld dword ptr ds:[unk_862e2c]
jmp short loc_69a689
loc_69a67b:
fld dword ptr ds:[unk_870e20]
jmp short loc_69a689
loc_69a683:
fld dword ptr ds:[unk_858fa0]
loc_69a689:
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 024h], ecx
jle near ptr loc_69a74a
push esi
mov esi, dword ptr ds:[unk_c1a318]
mov edi, edi
loc_69a6a0:
cmp eax, 1
jg short loc_69a6b1
fld dword ptr [esp + 02Ch]
fadd dword ptr ds:[unk_858fe4]
jmp short loc_69a6d1
loc_69a6b1:
fild dword ptr [esp + 8]
fild dword ptr [esp + 028h]
fdiv st(0), st(1)
fmul dword ptr ds:[_twoPi]
fsub dword ptr [esp + 02Ch]
fld dword ptr ds:[_Pi]
fdiv st(0), st(2)
faddp st(1), st(0)
fstp st(1)
loc_69a6d1:
fld st(0)
mov eax, dword ptr [edx + 014h]
test eax, eax
fsin
fmul st(0), st(2)
fstp dword ptr [esp + 018h]
fcos
fmul st(0), st(1)
je short loc_69a6eb
add eax, 030h
jmp short loc_69a6ee
loc_69a6eb:
lea eax, [edx + 4]
loc_69a6ee:
cmp esi, 018h
fld dword ptr [esp + 018h]
fadd dword ptr [eax]
fstp dword ptr [esp + 0Ch]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 8]
fstp dword ptr [esp + 014h]
jge short loc_69a736
lea eax, [esi + esi*2]
mov esi, dword ptr [esp + 0Ch]
lea eax, [eax*4 + unk_c1a31c]
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [eax + 8], esi
mov esi, dword ptr ds:[unk_c1a318]
inc esi
mov dword ptr ds:[unk_c1a318], esi
loc_69a736:
mov eax, dword ptr [edi]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 8], eax
jl near ptr loc_69a6a0
pop esi
loc_69a74a:
fstp st(0)
pop edi
add esp, 01Ch
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69a754:
dd offset loc_69a663
dd offset loc_69a66b
dd offset loc_69a673
dd offset loc_69a67b
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
