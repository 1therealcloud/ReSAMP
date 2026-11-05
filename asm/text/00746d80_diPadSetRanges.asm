.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c92149:byte
extern unk_c9214a:byte
public _diPadSetRanges
public loc_746dee
public loc_746e1e
public loc_746e2b
public loc_746e63
public loc_746e71
public loc_746e7d
public loc_746eb7
.text segment byte public use32 'CODE'
_diPadSetRanges:
sub esp, 0154h
push esi
mov esi, dword ptr [esp + 015Ch]
test esi, esi
mov dword ptr [esp + 01Ch], 013Ch
mov dword ptr [esp + 4], 018h
mov dword ptr [esp + 8], 010h
mov dword ptr [esp + 010h], 1
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 014h], 0FFFFF830h
mov dword ptr [esp + 018h], 07D0h
je short loc_746dee
mov eax, dword ptr [esi]
push 1
push 0
lea ecx, [esp + 024h]
push ecx
push esi
call dword ptr [eax + 038h]
test eax, eax
jl short loc_746dee
mov edx, dword ptr [esi]
lea eax, [esp + 4]
push eax
push 4
push esi
call dword ptr [edx + 018h]
test eax, eax
jl short loc_746e1e
loc_746dee:
test esi, esi
mov dword ptr [esp + 0Ch], 4
je short loc_746e2b
mov ecx, dword ptr [esi]
push 1
push 4
lea edx, [esp + 024h]
push edx
push esi
call dword ptr [ecx + 038h]
test eax, eax
jl short loc_746e2b
mov eax, dword ptr [esi]
lea ecx, [esp + 4]
push ecx
push 4
push esi
call dword ptr [eax + 018h]
test eax, eax
jge short loc_746e2b
loc_746e1e:
mov eax, 1
pop esi
add esp, 0154h
ret
loc_746e2b:
test esi, esi
push edi
mov edi, dword ptr [esp + 0164h]
mov dword ptr [esp + 010h], 8
je short loc_746e7d
mov edx, dword ptr [esi]
push 1
push 8
lea eax, [esp + 028h]
push eax
push esi
call dword ptr [edx + 038h]
test eax, eax
jl short loc_746e7d
mov ecx, dword ptr [esi]
lea edx, [esp + 8]
push edx
push 4
push esi
call dword ptr [ecx + 018h]
test eax, eax
jge short loc_746e71
loc_746e63:
pop edi
mov eax, 1
pop esi
add esp, 0154h
ret
loc_746e71:
mov eax, edi
shl eax, 4
mov byte ptr [eax + unk_c92149], 1
loc_746e7d:
test esi, esi
mov dword ptr [esp + 010h], 014h
je short loc_746eb7
mov ecx, dword ptr [esi]
push 1
push 014h
lea edx, [esp + 028h]
push edx
push esi
call dword ptr [ecx + 038h]
test eax, eax
jl short loc_746eb7
mov eax, dword ptr [esi]
lea ecx, [esp + 8]
push ecx
push 4
push esi
call dword ptr [eax + 018h]
test eax, eax
jl short loc_746e63
shl edi, 4
mov byte ptr [edi + unk_c9214a], 1
loc_746eb7:
pop edi
xor eax, eax
pop esi
add esp, 0154h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
