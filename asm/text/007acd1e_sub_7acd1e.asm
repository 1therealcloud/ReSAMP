.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dd0e0:byte
extern unk_8dd0e4:byte
public sub_7acd1e
public loc_7acd59
public loc_7acd85
public loc_7acde0
.text segment byte public use32 'CODE'
sub_7acd1e:
push ebp
mov ebp, esp
push ecx
push ecx
push edi
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 0Ch]
fld dword ptr [edx]
fmul dword ptr [edx]
fld dword ptr [edx + 4]
fmul dword ptr [edx + 4]
fld dword ptr [edx + 8]
fmul dword ptr [edx + 8]
fxch st(2)
faddp st(1), st(0)
faddp st(1), st(0)
fst dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
test eax, eax
jne short loc_7acd59
ffree st(0)
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
jmp near ptr loc_7acde0
loc_7acd59:
fld1
fsubp st(1), st(0)
fstp dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
and eax, 07FFFFFFFh
cmp eax, 03727C5ACh
jg short loc_7acd85
cmp ecx, edx
je short loc_7acde0
mov eax, dword ptr [edx]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [edx + 8]
mov dword ptr [ecx + 8], eax
jmp short loc_7acde0
loc_7acd85:
mov eax, dword ptr [ebp - 8]
mov edi, eax
shr edi, 0Ch
and eax, 0FFFFFFh
and edi, 0FF8h
or eax, 03F000000h
mov dword ptr [ebp - 4], eax
fld dword ptr [ebp - 4]
fmul dword ptr [edi + unk_8dd0e0]
mov eax, 0BEFFFFFFh
sub eax, dword ptr [ebp - 8]
fadd dword ptr [edi + unk_8dd0e4]
shr eax, 1
and eax, 0FF800000h
mov dword ptr [ebp - 4], eax
fmul dword ptr [ebp - 4]
fld dword ptr [edx]
fmul st(0), st(1)
fld dword ptr [edx + 4]
fmul st(0), st(2)
fld dword ptr [edx + 8]
fmul st(0), st(3)
fxch st(2)
fstp dword ptr [ecx]
fstp dword ptr [ecx + 4]
fstp dword ptr [ecx + 8]
fstp st(0)
jmp short loc_7acde0
loc_7acde0:
mov eax, dword ptr [ebp + 8]
pop edi
leave
ret 8
.text ends
end
