.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZNK4CPed7IsAliveEv:near
extern _minusPi:byte
extern _twoPi:byte
extern sub_61d6f0:near
extern unk_859004:byte
extern unk_8d2e48:byte
extern unk_8d2e8c:byte
extern unk_c17154:byte
public sub_624710
public loc_62472d
public loc_62473e
public loc_624743
public loc_62476a
public loc_6247aa
public loc_6247b4
public loc_6247cc
public loc_624801
public loc_62480c
public loc_62481a
public loc_624831
public loc_624847
public loc_62484e
public loc_624878
public loc_62489b
public loc_62489f
public loc_6248ae
public loc_6248b2
public loc_6248b4
public loc_6248e2
public loc_62490a
public loc_62490d
public loc_62491c
public loc_62491f
public loc_624967
public loc_62496e
public loc_62497a
public loc_62497d
public loc_62498c
public loc_624993
public loc_62499f
public loc_6249a2
public loc_6249cd
public loc_6249e0
public loc_6249f7
public loc_6249fb
public loc_624a31
public loc_624a34
.text segment byte public use32 'CODE'
sub_624710:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
or ebp, 0FFFFFFFFh
test eax, eax
push edi
mov byte ptr [esp + 013h], 1
je short loc_62472d
mov byte ptr [esp + 013h], 0
loc_62472d:
mov al, byte ptr [esi + 026h]
cmp al, 0Bh
jl short loc_62473e
cmp al, 0Eh
jg short loc_62473e
cmp byte ptr [esi + 024h], 4
jge short loc_624743
loc_62473e:
mov ebp, 1
loc_624743:
mov al, byte ptr [esi + 024h]
movsx ecx, al
sub ecx, 4
imul ecx, ecx, 088h
cmp al, 4
mov bl, byte ptr [ecx + unk_c17154]
jle short loc_62476a
cmp al, 7
jg short loc_62476a
mov edx, dword ptr [esp + 020h]
and bl, byte ptr [edx + 072Eh]
loc_62476a:
test bp, bp
jge near ptr loc_6248b4
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je near ptr loc_624831
mov al, byte ptr [esi + 025h]
cmp al, 3
je near ptr loc_624831
cmp al, 4
je near ptr loc_624831
mov ecx, dword ptr [esp + 020h]
push 1
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
xor edi, edi
test bl, 2
je short loc_6247aa
mov edi, 2
jmp short loc_6247b4
loc_6247aa:
test bl, 1
je short loc_6247b4
mov edi, 1
loc_6247b4:
mov eax, dword ptr [esp + 020h]
push eax
mov ecx, esi
call near ptr sub_61d6f0
test al, al
je short loc_6247cc
or ebp, 0FFFFFFFFh
jmp near ptr loc_6248b4
loc_6247cc:
mov cl, byte ptr [esi + 026h]
mov dl, byte ptr [esi + 027h]
db 03Ah,0CAh ; cmp cl, dl
je short loc_62481a
mov al, byte ptr [esi + 015h]
mov ebp, dword ptr ds:[unk_8d2e48]
movsx ebx, al
cmp ebx, ebp
jg short loc_62481a
inc al
mov byte ptr [esi + 015h], al
movsx eax, byte ptr [esi + 025h]
movsx edx, dl
movsx ecx, cl
sub eax, edx
add eax, ecx
test al, 1
je short loc_624801
xor ebp, ebp
jmp short loc_62480c
loc_624801:
and al, 2
neg al
sbb eax, eax
add eax, 2
mov ebp, eax
loc_62480c:
cmp bp, di
jle near ptr loc_6248b4
jmp near ptr loc_6248b2
loc_62481a:
movsx bp, byte ptr [esi + 025h]
inc ebp
cmp bp, di
jle near ptr loc_6248b4
or ebp, 0FFFFFFFFh
jmp near ptr loc_6248b4
loc_624831:
mov eax, dword ptr [esp + 020h]
cmp dword ptr [eax + 0534h], 4
jle short loc_62484e
test bl, 8
jne short loc_624847
mov byte ptr [esi + 024h], 4
loc_624847:
mov ebp, 4
jmp short loc_6248b4
loc_62484e:
push eax
mov ecx, esi
call near ptr sub_61d6f0
test al, al
je short loc_6248ae
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_624878
mov dl, byte ptr [esi + 026h]
cmp dl, byte ptr [esi + 027h]
je short loc_624878
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFFh
pop ebx
add esp, 0Ch
ret 4
loc_624878:
test bl, 4
je short loc_62489b
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_62489f
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_62489f
test dword ptr [eax + 046Ch], 04000000h
je short loc_62489f
loc_62489b:
mov byte ptr [esi + 024h], 4
loc_62489f:
pop edi
pop esi
pop ebp
mov eax, 3
pop ebx
add esp, 0Ch
ret 4
loc_6248ae:
mov byte ptr [esi + 015h], 0
loc_6248b2:
xor ebp, ebp
loc_6248b4:
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_624a31
mov edx, dword ptr [esp + 020h]
mov ebx, dword ptr [edx + 047Ch]
add ebx, 0130h
mov dword ptr [esp + 014h], 0C47A0000h
mov dword ptr [esp + 018h], 0447A0000h
xor edi, edi
loc_6248e2:
mov ecx, dword ptr [ebx + edi*4]
test ecx, ecx
je near ptr loc_6249fb
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_6249fb
mov esi, dword ptr [esp + 020h]
mov edx, dword ptr [esi + 014h]
test edx, edx
je short loc_62490a
lea esi, [edx + 030h]
jmp short loc_62490d
loc_62490a:
add esi, 4
loc_62490d:
mov ecx, dword ptr [ebx + edi*4]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_62491c
add eax, 030h
jmp short loc_62491f
loc_62491c:
lea eax, [ecx + 4]
loc_62491f:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_8d2e8c]
fmul dword ptr ds:[unk_8d2e8c]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne near ptr loc_6249fb
test edx, edx
je short loc_624967
lea esi, [edx + 030h]
jmp short loc_62496e
loc_624967:
mov esi, dword ptr [esp + 020h]
add esi, 4
loc_62496e:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_62497a
add eax, 030h
jmp short loc_62497d
loc_62497a:
lea eax, [ecx + 4]
loc_62497d:
test edx, edx
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
je short loc_62498c
add edx, 030h
jmp short loc_624993
loc_62498c:
mov edx, dword ptr [esp + 020h]
add edx, 4
loc_624993:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_62499f
add eax, 030h
jmp short loc_6249a2
loc_62499f:
lea eax, [ecx + 4]
loc_6249a2:
fld dword ptr [eax]
mov eax, dword ptr [esp + 020h]
fsub dword ptr [edx]
fchs
fxch st(1)
fpatan
fld dword ptr [eax + 0558h]
fsubr st(0), st(1)
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_6249cd
fsub dword ptr ds:[_twoPi]
jmp short loc_6249e0
loc_6249cd:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_6249e0
fadd dword ptr ds:[_twoPi]
loc_6249e0:
fabs
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_6249f7
fstp dword ptr [esp + 018h]
fstp dword ptr [esp + 014h]
jmp short loc_6249fb
loc_6249f7:
fstp st(0)
fstp st(0)
loc_6249fb:
inc edi
cmp edi, 010h
jl near ptr loc_6248e2
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859004]
fnstsw ax
test ah, 041h
mov ax, bp
jne short loc_624a34
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
mov dword ptr [edx + 055Ch], ecx
pop ebx
add esp, 0Ch
ret 4
loc_624a31:
mov ax, bp
loc_624a34:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
db 090h,090h
.text ends
end
