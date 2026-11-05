.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_c1a2c0:byte
extern unk_c1a318:byte
extern unk_c1a31c:byte
extern unk_c1a4d8:byte
extern unk_c1a4dc:byte
public sub_69b5b0
public loc_69b5f5
public loc_69b630
public loc_69b653
public loc_69b68d
public loc_69b6c8
public loc_69b6ca
public loc_69b6e3
public loc_69b6f5
public loc_69b6f6
.text segment byte public use32 'CODE'
sub_69b5b0:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov ecx, 01Fh
mov edi, offset unk_c1a4d8
rep movsd
mov eax, dword ptr ds:[unk_c1a4d8]
test eax, eax
je near ptr loc_69b6f6
or eax, 0FFFFFFFFh
mov ecx, 8
mov edi, offset unk_c1a2c0
rep stosd
mov eax, dword ptr ds:[unk_c1a318]
push ebp
xor ebp, ebp
test eax, eax
jle near ptr loc_69b6f5
mov edi, offset unk_c1a31c
push ebx
loc_69b5f5:
fld dword ptr [edi]
mov eax, dword ptr ds:[unk_c1a4d8]
fsub dword ptr [esp + 01Ch]
or ebx, 0FFFFFFFFh
fld dword ptr [edi + 4]
xor esi, esi
test eax, eax
fsub dword ptr [esp + 020h]
fld st(0)
mov dword ptr [esp + 010h], 03ECCCCCDh
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 018h]
jle near ptr loc_69b6e3
loc_69b630:
mov eax, dword ptr [esi*4 + unk_c1a2c0]
test eax, eax
mov edx, dword ptr [esi*4 + unk_c1a4dc]
jge near ptr loc_69b6ca
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_69b653
lea eax, [edx + 4]
loc_69b653:
fld dword ptr [eax]
fsub dword ptr [esp + 01Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld dword ptr ds:[fOne]
fadd st(0), st(1)
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne short loc_69b6c8
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_69b68d
lea eax, [edx + 4]
loc_69b68d:
fld dword ptr [eax]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fadd dword ptr [esp + 018h]
fsub st(0), st(1)
fdivrp st(1), st(0)
fsubr dword ptr ds:[fOne]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_69b6c8
fstp dword ptr [esp + 010h]
mov ebx, esi
jmp short loc_69b6ca
loc_69b6c8:
fstp st(0)
loc_69b6ca:
mov eax, dword ptr ds:[unk_c1a4d8]
inc esi
cmp esi, eax
jl near ptr loc_69b630
test ebx, ebx
jl short loc_69b6e3
mov dword ptr [ebx*4 + unk_c1a2c0], ebp
loc_69b6e3:
mov eax, dword ptr ds:[unk_c1a318]
inc ebp
add edi, 0Ch
cmp ebp, eax
jl near ptr loc_69b5f5
pop ebx
loc_69b6f5:
pop ebp
loc_69b6f6:
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
