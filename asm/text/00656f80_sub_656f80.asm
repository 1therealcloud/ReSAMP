.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN7CVector15NormaliseAndMagEv:near
extern _rand:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858f9c:byte
public sub_656f80
public loc_657081
public loc_657084
public loc_657120
public loc_6571e1
public loc_6571e3
public loc_6571e7
.text segment byte public use32 'CODE'
sub_656f80:
sub esp, 088h
push esi
mov esi, ecx
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
lea eax, [esi + 02Ch]
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 048h], 0
fmul dword ptr ds:[unk_858c7c]
mov dword ptr [esp + 04Ch], 03F800000h
fadd dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], ecx
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
fmul dword ptr [eax + 8]
mov dword ptr [esp + 030h], edx
lea edx, [esp + 044h]
push edx
push eax
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
lea eax, [esp + 088h]
push eax
mov dword ptr [esp + 040h], ecx
call near ptr _Z12CrossProductRK7CVectorS1_
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
call near ptr _rand
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 090h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fld dword ptr [esp + 024h]
fmul st(0), st(2)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fmul st(0), st(2)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 028h]
je short loc_657081
add eax, 030h
jmp short loc_657084
loc_657081:
lea eax, [ecx + 4]
loc_657084:
fld dword ptr [eax + 8]
mov ecx, dword ptr [eax]
fsub dword ptr ds:[unk_858b8c]
push 0
fld dword ptr [eax + 4]
push 0
fst dword ptr [esp + 044h]
mov dword ptr [esp + 040h], ecx
fld st(1)
push 0
fstp dword ptr [esp + 04Ch]
push 0
fld dword ptr [esp + 048h]
push 0
fadd dword ptr [esp + 040h]
push 0
push 0
push 1
fstp dword ptr [esp + 024h]
lea edx, [esp + 070h]
fld dword ptr [esp + 050h]
push edx
fadd st(0), st(1)
lea eax, [esp + 078h]
push eax
lea ecx, [esp + 02Ch]
fstp dword ptr [esp + 030h]
push ecx
lea edx, [esp + 064h]
fstp st(0)
push edx
fxch st(1)
fadd st(0), st(1)
fstp dword ptr [esp + 03Ch]
fstp st(0)
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
test al, al
jne short loc_657120
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax]
cmp ecx, 8
jge near ptr loc_6571e3
lea ecx, [ecx + ecx*2]
lea edx, [eax + ecx*4 + 4]
mov ecx, dword ptr [esp + 4]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [edx + 8], ecx
jmp near ptr loc_6571e1
loc_657120:
fld dword ptr [esp + 054h]
lea ecx, [esp + 010h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 018h]
call near ptr _ZN7CVector15NormaliseAndMagEv
fcomp dword ptr ds:[unk_858f9c]
fnstsw ax
test ah, 1
jne near ptr loc_6571e7
fld dword ptr [esp + 010h]
mov edx, dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858f9c]
mov eax, dword ptr [esp + 058h]
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858f9c]
mov dword ptr [esp + 8], eax
fld dword ptr [esp + 018h]
mov eax, dword ptr [esi + 010h]
fmul dword ptr ds:[unk_858f9c]
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 0Ch], ecx
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 054h]
fsub st(0), st(2)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 8]
fsub st(0), st(1)
fstp dword ptr [esp + 8]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
cmp ecx, 8
jge short loc_6571e3
lea edx, [ecx + ecx*2]
lea ecx, [eax + edx*4 + 4]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], edx
loc_6571e1:
inc dword ptr [eax]
loc_6571e3:
or byte ptr [esi + 049h], 8
loc_6571e7:
pop esi
add esp, 088h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
