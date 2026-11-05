.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8599b8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public sub_6e45b0
public loc_6e45c8
public loc_6e45d2
public loc_6e45de
public loc_6e45e3
public loc_6e45e9
public loc_6e45f5
public loc_6e4601
public loc_6e4614
public loc_6e4617
public loc_6e464f
public loc_6e4657
public loc_6e4663
.text segment byte public use32 'CODE'
sub_6e45b0:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 01Ch]
sub esp, 080h
push ebx
push esi
push edi
xor edi, edi
test eax, eax
je short loc_6e45c8
mov edx, eax
loc_6e45c8:
mov eax, dword ptr [ecx + 01A0Ch]
test eax, eax
je short loc_6e45e9
loc_6e45d2:
cmp eax, edx
mov ecx, dword ptr [eax + 4]
je short loc_6e45de
cmp dword ptr [eax + 01Ch], edx
jne short loc_6e45e3
loc_6e45de:
mov dword ptr [esp + edi*4 + 0Ch], eax
inc edi
loc_6e45e3:
test ecx, ecx
mov eax, ecx
jne short loc_6e45d2
loc_6e45e9:
xor esi, esi
test edi, edi
jle short loc_6e464f
mov ebx, dword ptr ds:[unk_b6f03c]
loc_6e45f5:
test ebx, ebx
lea edx, [ebx + 030h]
jne short loc_6e4601
mov edx, offset unk_b6f02c
loc_6e4601:
mov eax, dword ptr [esp + esi*4 + 0Ch]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6e4614
lea eax, [ecx + 030h]
jmp short loc_6e4617
loc_6e4614:
add eax, 4
loc_6e4617:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_8599b8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jnp short loc_6e4663
inc esi
cmp esi, edi
jl short loc_6e45f5
loc_6e464f:
xor eax, eax
test edi, edi
jle short loc_6e4663
mov cl, 1
loc_6e4657:
mov edx, dword ptr [esp + eax*4 + 0Ch]
inc eax
cmp eax, edi
mov byte ptr [edx + 0Dh], cl
jl short loc_6e4657
loc_6e4663:
pop edi
pop esi
pop ebx
add esp, 080h
ret 4
db 090h
.text ends
end
