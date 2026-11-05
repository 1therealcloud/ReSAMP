.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern unk_858ca0:byte
public sub_41cfb0
public loc_41cfde
public loc_41d003
public loc_41d010
public loc_41d02e
public loc_41d04e
public loc_41d06d
public loc_41d08f
public loc_41d09f
public loc_41d0ac
public loc_41d0cc
public loc_41d0d1
.text segment byte public use32 'CODE'
sub_41cfb0:
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx + 03BAh]
push ebx
mov bl, 9
db 03Ah,0C3h ; cmp al, bl
push esi
push edi
jne short loc_41d02e
mov edx, dword ptr [esp + 014h]
fld dword ptr [edx]
fsub dword ptr [ecx + 03ECh]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41cfde
fchs
loc_41cfde:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je short loc_41d010
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 03F0h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41d003
fchs
loc_41d003:
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jne short loc_41d08f
loc_41d010:
mov eax, edx
mov esi, dword ptr [eax]
mov dword ptr [ecx + 03ECh], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [ecx + 03F0h], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 03F4h], eax
jmp short loc_41d08f
loc_41d02e:
mov al, byte ptr [esp + 01Ch]
test al, al
mov dl, byte ptr [esp + 018h]
mov byte ptr [ecx + 03B9h], dl
mov byte ptr [ecx + 03BBh], 0
je short loc_41d04e
mov byte ptr [ecx + 03D0h], 014h
loc_41d04e:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 03ACh], eax
mov al, byte ptr [ecx + 036h]
mov dl, al
and dl, 0F8h
cmp dl, 060h
je short loc_41d06d
and al, 7
or al, 018h
mov byte ptr [ecx + 036h], al
loc_41d06d:
mov edx, dword ptr [esp + 014h]
mov esi, edx
mov edi, dword ptr [esi]
lea eax, [ecx + 03ECh]
mov dword ptr [eax], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [eax + 4], edi
mov esi, dword ptr [esi + 8]
mov dword ptr [eax + 8], esi
mov byte ptr [ecx + 03BAh], bl
loc_41d08f:
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_41d0cc
lea ebx, [ecx + 4]
lea edi, [ecx + 4]
loc_41d09f:
test eax, eax
lea esi, [eax + 030h]
jne short loc_41d0d1
lea esi, [ecx + 4]
lea eax, [ecx + 4]
loc_41d0ac:
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [esi + 4]
fsub dword ptr [edx + 4]
fmulp st(1), st(0)
fld dword ptr [edi]
pop edi
fsub dword ptr [edx]
pop esi
fld dword ptr [ebx]
pop ebx
fsub dword ptr [edx]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
ret
loc_41d0cc:
lea edi, [eax + 030h]
jmp short loc_41d09f
loc_41d0d1:
add eax, 030h
jmp short loc_41d0ac
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
