.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes6aRopesE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern sub_556070:near
extern unk_b768b4:byte
extern unk_b768c0:byte
extern unk_b76a38:byte
extern unk_b76bb8:byte
extern unk_b76bbc:byte
extern unk_b76bc0:byte
extern unk_b76bc4:byte
extern unk_b76bc8:byte
extern unk_b76bcc:byte
extern unk_b76bd0:byte
extern unk_b76bd4:byte
extern unk_b76bd8:byte
extern unk_b76bdc:byte
extern unk_b76bdd:byte
extern unk_b76bde:byte
extern unk_b76bdf:byte
extern unk_b784f8:byte
extern unk_b7851d:byte
public _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali
public loc_556b54
public loc_556b5d
public loc_556b73
public loc_556b92
public loc_556c10
public loc_556c4b
public loc_556c5d
public loc_556d10
public loc_556d1a
public loc_556d3c
public loc_556d56
public loc_556d5c
public loc_556d74
public loc_556d8a
public loc_556da0
public loc_556db6
public loc_556dca
public loc_556de5
public loc_556fc4
public loc_557015
public loc_557048
public loc_557081
public loc_5570aa
public loc_5570fb
public loc_557125
public loc_557174
public loc_5571a2
public loc_5571f1
public loc_55721f
public loc_55726e
public loc_55729c
public loc_5572eb
public loc_557319
public loc_557368
public loc_557396
public loc_5573e6
public loc_557412
public loc_557480
public loc_5574b5
public loc_5574de
public loc_5574fc
public loc_557514
.text segment byte public use32 'CODE'
_ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali:
mov edx, dword ptr [esp + 4]
sub esp, 038h
push ebx
push ebp
push esi
xor ebx, ebx
push edi
xor eax, eax
mov ecx, offset unk_b76bb8
loc_556b54:
cmp byte ptr [ecx + 025h], bl
je short loc_556b5d
cmp dword ptr [ecx], edx
je short loc_556b92
loc_556b5d:
add ecx, 0328h
inc eax
cmp ecx, offset unk_b784f8
jl short loc_556b54
xor esi, esi
mov eax, offset unk_b76bdd
loc_556b73:
cmp byte ptr [eax], bl
je near ptr loc_556c5d
add eax, 0328h
inc esi
cmp eax, offset unk_b7851d
jl short loc_556b73
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 038h
ret
loc_556b92:
mov edi, dword ptr [esp + 054h]
imul eax, eax, 0328h
mov ebp, dword ptr [esp + 058h]
mov esi, dword ptr [esp + 05Ch]
lea ecx, [eax + _ZN6CRopes6aRopesE]
mov edx, ecx
mov dword ptr [edx], edi
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], esi
lea edx, [eax + unk_b76a38]
mov dword ptr [esp + 03Ch], 0
mov ebx, dword ptr [esp + 03Ch]
mov esi, edx
mov dword ptr [esi], ebx
mov dword ptr [esp + 040h], 0
mov ebx, dword ptr [esp + 040h]
mov dword ptr [esi + 4], ebx
mov dword ptr [esp + 044h], 0
mov ebx, dword ptr [esp + 044h]
mov dword ptr [esi + 8], ebx
or byte ptr [eax + unk_b76bdf], 1
mov bl, byte ptr [esp + 064h]
xor esi, esi
test bl, bl
mov dword ptr [esp + 018h], ecx
mov byte ptr [eax + unk_b76bdc], bl
jb short loc_556c4b
mov dword ptr [esp + 03Ch], esi
mov dword ptr [esp + 040h], esi
mov dword ptr [esp + 044h], esi
nop
loc_556c10:
mov ebx, dword ptr [esp + 05Ch]
lea ecx, [edx - 0180h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], ebx
mov ebx, dword ptr [esp + 03Ch]
mov ecx, edx
mov dword ptr [ecx], ebx
mov ebx, dword ptr [esp + 040h]
mov dword ptr [ecx + 4], ebx
mov ebx, dword ptr [esp + 044h]
mov dword ptr [ecx + 8], ebx
movzx ecx, byte ptr [eax + unk_b76bdc]
inc esi
add edx, 0Ch
cmp esi, ecx
jle short loc_556c10
mov ecx, dword ptr [esp + 018h]
loc_556c4b:
call near ptr sub_556070
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 038h
ret
loc_556c5d:
mov ecx, dword ptr [esp + 058h]
imul esi, esi, 0328h
mov dword ptr [esi + unk_b76bb8], edx
mov edx, dword ptr [esp + 054h]
lea eax, [esi + _ZN6CRopes6aRopesE]
mov dword ptr [esp + 018h], eax
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
mov dword ptr [esp + 03Ch], 0
mov ecx, dword ptr [esp + 03Ch]
lea eax, [esi + unk_b76a38]
mov dword ptr [eax], ecx
mov dword ptr [esp + 040h], 0
mov edx, dword ptr [esp + 040h]
mov dword ptr [eax + 4], edx
mov dl, byte ptr [esp + 064h]
mov dword ptr [esp + 044h], 0
mov ecx, dword ptr [esp + 044h]
mov dword ptr [eax + 8], ecx
mov al, byte ptr [esp + 068h]
mov cl, byte ptr [esi + unk_b76bdf]
and al, 1
shl al, 2
and cl, 0F9h
or al, cl
mov ecx, dword ptr [esp + 06Ch]
or al, 1
cmp ecx, ebx
mov byte ptr [esi + unk_b76bdc], dl
mov byte ptr [esi + unk_b76bdf], al
mov dword ptr [esi + unk_b76bbc], ebx
mov dword ptr [esi + unk_b76bcc], ebx
mov dword ptr [esi + unk_b76bd0], ebx
je short loc_556d10
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
jne short loc_556d10
mov dword ptr [esi + unk_b76bd4], 03F666666h
jmp short loc_556d1a
loc_556d10:
mov dword ptr [esi + unk_b76bd4], 03F000000h
loc_556d1a:
cmp ecx, ebx
mov dl, byte ptr [esp + 050h]
lea eax, [esi + unk_b76bc8]
mov byte ptr [esi + unk_b76bde], bl
mov dword ptr [eax], ecx
mov byte ptr [esi + unk_b76bdd], dl
je short loc_556d3c
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_556d3c:
cmp byte ptr [esp + 060h], bl
je short loc_556d56
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
mov dword ptr [esi + unk_b76bd8], ecx
jmp short loc_556d5c
loc_556d56:
mov dword ptr [esi + unk_b76bd8], ebx
loc_556d5c:
mov al, byte ptr [esi + unk_b76bdd]
movzx ecx, al
add ecx, -3
cmp ecx, 4
db 077h,049h ; ja 0x556db6
db 0FFh,024h,08Dh,014h,075h,055h,00h ; jmp dword ptr [ecx*4 + 0x557514]
loc_556d74:
mov dword ptr [esi + unk_b76bc0], 042480000h
mov dword ptr [esi + unk_b76bc4], 03FCE739Dh
jmp short loc_556dca
loc_556d8a:
mov dword ptr [esi + unk_b76bc0], 042880000h
mov dword ptr [esi + unk_b76bc4], 0400C6319h
jmp short loc_556dca
loc_556da0:
mov dword ptr [esi + unk_b76bc0], 041200000h
mov dword ptr [esi + unk_b76bc4], 03EA5294Ah
jmp short loc_556dca
loc_556db6:
mov dword ptr [esi + unk_b76bc0], 041A00000h
mov dword ptr [esi + unk_b76bc4], 03F25294Ah
loc_556dca:
cmp al, 4
jb near ptr loc_557015
cmp al, 7
ja near ptr loc_557015
mov edx, 1
lea eax, [esi + unk_b768c0]
loc_556de5:
fld dword ptr [esi + unk_b76bc4]
mov ecx, dword ptr [eax - 8]
fld dword ptr [eax - 4]
mov dword ptr [esp + 024h], ecx
mov ebx, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax]
lea ecx, [eax + 4]
fsub st(0), st(1)
mov edi, ecx
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], ebx
fstp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
mov dword ptr [edi + 8], ebx
fstp st(0)
mov ecx, dword ptr [ecx]
fld dword ptr [esi + unk_b76bc4]
fld dword ptr [eax + 8]
mov dword ptr [esp + 024h], ecx
mov ebx, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 0Ch]
lea ecx, [eax + 010h]
fsub st(0), st(1)
mov edi, ecx
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], ebx
fstp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
mov dword ptr [edi + 8], ebx
fstp st(0)
mov ecx, dword ptr [ecx]
fld dword ptr [esi + unk_b76bc4]
fld dword ptr [eax + 014h]
mov dword ptr [esp + 024h], ecx
mov ebx, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 018h]
lea ecx, [eax + 01Ch]
fsub st(0), st(1)
mov edi, ecx
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], ebx
fstp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
mov dword ptr [edi + 8], ebx
fstp st(0)
fld dword ptr [esi + unk_b76bc4]
mov ecx, dword ptr [ecx]
fld dword ptr [eax + 020h]
mov dword ptr [esp + 024h], ecx
mov ebx, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 024h]
lea ecx, [eax + 028h]
fsub st(0), st(1)
mov edi, ecx
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], ebx
fstp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
fstp st(0)
mov dword ptr [edi + 8], ebx
fld dword ptr [esi + unk_b76bc4]
mov ecx, dword ptr [ecx]
fld dword ptr [eax + 02Ch]
mov dword ptr [esp + 024h], ecx
mov ebx, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 030h]
lea ecx, [eax + 034h]
fsub st(0), st(1)
mov edi, ecx
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], ebx
fstp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
fstp st(0)
mov dword ptr [edi + 8], ebx
mov ecx, dword ptr [ecx]
fld dword ptr [esi + unk_b76bc4]
fld dword ptr [eax + 038h]
mov dword ptr [esp + 024h], ecx
mov ebx, dword ptr [esp + 024h]
lea ecx, [eax + 040h]
mov edi, ecx
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 03Ch]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
fsub st(0), st(1)
mov dword ptr [edi + 4], ebx
add edx, 8
fstp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
fstp st(0)
mov dword ptr [edi + 8], ebx
fld dword ptr [esi + unk_b76bc4]
mov ecx, dword ptr [ecx]
fld dword ptr [eax + 044h]
mov dword ptr [esp + 024h], ecx
mov ebx, dword ptr [esp + 024h]
lea ecx, [eax + 04Ch]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 048h]
mov edi, ecx
fsub st(0), st(1)
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], ebx
fstp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
fstp st(0)
mov dword ptr [edi + 8], ebx
fld dword ptr [esi + unk_b76bc4]
mov ecx, dword ptr [ecx]
fld dword ptr [eax + 050h]
mov dword ptr [esp + 024h], ecx
mov edi, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 054h]
lea ecx, [eax + 058h]
fsub st(0), st(1)
mov dword ptr [ecx], edi
mov edi, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], edi
fstp dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 02Ch]
add eax, 060h
fstp st(0)
cmp edx, 019h
mov dword ptr [ecx + 8], edi
jl near ptr loc_556de5
cmp edx, 020h
jge near ptr loc_5574fc
lea eax, [edx + edx*2]
mov ecx, 020h
lea eax, [esi + eax*4 + unk_b768b4]
sub ecx, edx
loc_556fc4:
fld dword ptr [esi + unk_b76bc4]
mov edx, dword ptr [eax - 8]
fld dword ptr [eax - 4]
mov dword ptr [esp + 024h], edx
mov edi, dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax]
lea edx, [eax + 4]
fsub st(0), st(1)
mov dword ptr [edx], edi
mov edi, dword ptr [esp + 028h]
mov dword ptr [edx + 4], edi
fstp dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 02Ch]
add eax, 0Ch
fstp st(0)
dec ecx
mov dword ptr [edx + 8], edi
jne short loc_556fc4
mov ecx, dword ptr [esp + 018h]
call near ptr sub_556070
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 038h
ret
loc_557015:
mov ecx, 1
mov dword ptr [esp + 03Ch], 0
mov edi, dword ptr [esp + 03Ch]
mov dword ptr [esp + 040h], 0
mov edx, dword ptr [esp + 040h]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 020h], ebx
lea eax, [esi + unk_b768c0]
loc_557048:
fld dword ptr [esi + unk_b76bc4]
and ecx, 1
mov dword ptr [esp + 010h], ecx
lea ecx, [eax + 4]
je short loc_557081
fadd dword ptr [eax - 8]
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax - 4]
fstp dword ptr [esp + 028h]
fld dword ptr [eax]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_5570aa
loc_557081:
fld dword ptr [eax - 8]
fsub st(0), st(1)
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax - 4]
fstp dword ptr [esp + 034h]
fld dword ptr [eax]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ecx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_5570aa:
mov dword ptr [ecx + 8], ebp
mov ebp, dword ptr [esp + 044h]
lea ecx, [eax + 0184h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], ebp
fld dword ptr [esi + unk_b76bc4]
and ebx, 1
lea ecx, [eax + 010h]
mov dword ptr [esp + 014h], ebx
mov ebx, ecx
je short loc_5570fb
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax + 8]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 0Ch]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_557125
loc_5570fb:
fld dword ptr [eax + 4]
fsub st(0), st(1)
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax + 8]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 0Ch]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_557125:
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 044h]
lea ebx, [eax + 0190h]
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], ebp
fld dword ptr [esi + unk_b76bc4]
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je short loc_557174
fadd dword ptr [ecx]
lea ecx, [eax + 01Ch]
mov ebx, ecx
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax + 014h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 018h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_5571a2
loc_557174:
fld dword ptr [ecx]
lea ecx, [eax + 01Ch]
fsub st(0), st(1)
mov ebx, ecx
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax + 014h]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 018h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_5571a2:
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 044h]
lea ebx, [eax + 019Ch]
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], ebp
fld dword ptr [esi + unk_b76bc4]
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
je short loc_5571f1
fadd dword ptr [ecx]
lea ecx, [eax + 028h]
mov ebx, ecx
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax + 020h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 024h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_55721f
loc_5571f1:
fld dword ptr [ecx]
lea ecx, [eax + 028h]
fsub st(0), st(1)
mov ebx, ecx
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax + 020h]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 024h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_55721f:
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 044h]
lea ebx, [eax + 01A8h]
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], ebp
fld dword ptr [esi + unk_b76bc4]
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je short loc_55726e
fadd dword ptr [ecx]
lea ecx, [eax + 034h]
mov ebx, ecx
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax + 02Ch]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 030h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_55729c
loc_55726e:
fld dword ptr [ecx]
lea ecx, [eax + 034h]
fsub st(0), st(1)
mov ebx, ecx
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax + 02Ch]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 030h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_55729c:
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 044h]
lea ebx, [eax + 01B4h]
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], ebp
fld dword ptr [esi + unk_b76bc4]
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
je short loc_5572eb
fadd dword ptr [ecx]
lea ecx, [eax + 040h]
mov ebx, ecx
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax + 038h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 03Ch]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_557319
loc_5572eb:
fld dword ptr [ecx]
lea ecx, [eax + 040h]
fsub st(0), st(1)
mov ebx, ecx
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax + 038h]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 03Ch]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_557319:
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 044h]
lea ebx, [eax + 01C0h]
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], ebp
fld dword ptr [esi + unk_b76bc4]
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je short loc_557368
fadd dword ptr [ecx]
lea ecx, [eax + 04Ch]
mov ebx, ecx
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax + 044h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 048h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_557396
loc_557368:
fld dword ptr [ecx]
lea ecx, [eax + 04Ch]
fsub st(0), st(1)
mov ebx, ecx
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax + 044h]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 048h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_557396:
mov dword ptr [ebx + 8], ebp
lea ebx, [eax + 01CCh]
mov ebp, ebx
mov ebx, dword ptr [esp + 044h]
mov dword ptr [ebp], edi
mov dword ptr [ebp + 4], edx
mov dword ptr [ebp + 8], ebx
fld dword ptr [esi + unk_b76bc4]
mov ebp, dword ptr [esp + 014h]
test ebp, ebp
je short loc_5573e6
fadd dword ptr [ecx]
lea ecx, [eax + 058h]
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax + 050h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 054h]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_557412
loc_5573e6:
fld dword ptr [ecx]
lea ecx, [eax + 058h]
fsub st(0), st(1)
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax + 050h]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 054h]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ecx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_557412:
mov dword ptr [ecx + 8], ebp
lea ecx, [eax + 01D8h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], ebx
mov ebx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
add ebx, 8
add ecx, 8
lea ebp, [ebx + 8]
add eax, 060h
cmp ebp, 020h
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], ebx
jl near ptr loc_557048
cmp ecx, 020h
jge near ptr loc_5574fc
lea edx, [ecx + ecx*2]
mov dword ptr [esp + 03Ch], 0
mov edi, dword ptr [esp + 03Ch]
mov dword ptr [esp + 040h], 0
lea eax, [esi + edx*4 + unk_b768b4]
mov edx, dword ptr [esp + 040h]
mov dword ptr [esp + 044h], 0
jmp short loc_557480
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_557480:
test cl, 1
fld dword ptr [esi + unk_b76bc4]
lea ebx, [eax + 4]
je short loc_5574b5
fadd dword ptr [eax - 8]
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fld dword ptr [eax - 4]
fstp dword ptr [esp + 028h]
fld dword ptr [eax]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_5574de
loc_5574b5:
fld dword ptr [eax - 8]
fsub st(0), st(1)
fstp dword ptr [esp + 030h]
mov ebp, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [eax - 4]
fstp dword ptr [esp + 034h]
fld dword ptr [eax]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 038h]
loc_5574de:
mov dword ptr [ebx + 8], ebp
mov ebp, dword ptr [esp + 044h]
lea ebx, [eax + 0184h]
mov dword ptr [ebx], edi
inc ecx
mov dword ptr [ebx + 4], edx
add eax, 0Ch
cmp ecx, 020h
mov dword ptr [ebx + 8], ebp
jl short loc_557480
loc_5574fc:
mov ecx, dword ptr [esp + 018h]
call near ptr sub_556070
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 038h
ret
db 08Bh,0FFh
loc_557514:
dd offset loc_556da0
db 074h,06Dh,055h,00h,08Ah,06Dh,055h,00h,08Ah,06Dh,055h,00h,08Ah,06Dh,055h,00h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
