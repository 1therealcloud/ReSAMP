.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2e00:near
extern sub_7d33d0:near
extern sub_7dec70:near
extern sub_7e1230:near
public sub_7d4720
public loc_7d473d
public loc_7d474f
public loc_7d47d5
public loc_7d47fb
public loc_7d4820
public loc_7d4853
public loc_7d486b
public loc_7d487b
public loc_7d489f
public loc_7d48b7
public loc_7d48c7
public loc_7d48eb
public loc_7d4903
public loc_7d4913
.text segment byte public use32 'CODE'
sub_7d4720:
mov eax, dword ptr [esp + 8]
sub esp, 040h
test eax, eax
push ebx
mov ebx, dword ptr [esp + 048h]
push ebp
push esi
push edi
je short loc_7d473d
push eax
push ebx
call near ptr sub_7d33d0
add esp, 8
loc_7d473d:
mov eax, dword ptr [esp + 05Ch]
test eax, eax
je short loc_7d474f
push eax
push ebx
call near ptr sub_7d33d0
add esp, 8
loc_7d474f:
mov eax, dword ptr [ebx + 0ACh]
push eax
push ebx
call near ptr sub_7dec70
mov ecx, dword ptr [ebx + 0ECh]
push ecx
push ebx
call near ptr sub_7dec70
mov edx, dword ptr [ebx + 0E8h]
push edx
push ebx
call near ptr sub_7dec70
mov eax, dword ptr [ebx + 01A0h]
push eax
push ebx
call near ptr sub_7dec70
mov ecx, dword ptr [ebx + 01A4h]
push ecx
push ebx
call near ptr sub_7dec70
mov edx, dword ptr [ebx + 0164h]
push edx
push ebx
call near ptr sub_7dec70
mov eax, dword ptr [ebx + 0168h]
push eax
push ebx
call near ptr sub_7dec70
mov ecx, dword ptr [ebx + 016Ch]
push ecx
push ebx
call near ptr sub_7dec70
mov eax, dword ptr [ebx + 01C4h]
add esp, 040h
test ah, 010h
je short loc_7d47d5
mov edx, dword ptr [ebx + 0114h]
push edx
push ebx
call near ptr sub_7d2e00
add esp, 8
loc_7d47d5:
mov ecx, dword ptr [ebx + 01C4h]
and ch, 0EFh
mov eax, ecx
mov dword ptr [ebx + 01C4h], ecx
test ah, 020h
je short loc_7d47fb
mov eax, dword ptr [ebx + 0188h]
push eax
push ebx
call near ptr sub_7dec70
add esp, 8
loc_7d47fb:
mov edx, dword ptr [ebx + 01C4h]
and dh, 0DFh
mov eax, edx
mov dword ptr [ebx + 01C4h], edx
test al, 8
je short loc_7d4820
mov ecx, dword ptr [ebx + 01A8h]
push ecx
push ebx
call near ptr sub_7dec70
add esp, 8
loc_7d4820:
mov ecx, dword ptr [ebx + 01C4h]
mov eax, dword ptr [ebx + 0170h]
and ecx, 0FFFFFFF7h
test eax, eax
mov dword ptr [ebx + 01C4h], ecx
je short loc_7d487b
mov esi, dword ptr [ebx + 0158h]
mov ecx, 8
sub ecx, esi
mov esi, 1
shl esi, cl
xor edi, edi
test esi, esi
jle short loc_7d486b
loc_7d4853:
mov edx, dword ptr [ebx + 0170h]
mov eax, dword ptr [edx + edi*4]
push eax
push ebx
call near ptr sub_7dec70
add esp, 8
inc edi
cmp edi, esi
jl short loc_7d4853
loc_7d486b:
mov ecx, dword ptr [ebx + 0170h]
push ecx
push ebx
call near ptr sub_7dec70
add esp, 8
loc_7d487b:
mov eax, dword ptr [ebx + 0174h]
test eax, eax
je short loc_7d48c7
mov esi, dword ptr [ebx + 0158h]
mov ecx, 8
sub ecx, esi
mov esi, 1
shl esi, cl
xor edi, edi
test esi, esi
jle short loc_7d48b7
loc_7d489f:
mov edx, dword ptr [ebx + 0174h]
mov eax, dword ptr [edx + edi*4]
push eax
push ebx
call near ptr sub_7dec70
add esp, 8
inc edi
cmp edi, esi
jl short loc_7d489f
loc_7d48b7:
mov ecx, dword ptr [ebx + 0174h]
push ecx
push ebx
call near ptr sub_7dec70
add esp, 8
loc_7d48c7:
mov eax, dword ptr [ebx + 0178h]
test eax, eax
je short loc_7d4913
mov esi, dword ptr [ebx + 0158h]
mov ecx, 8
sub ecx, esi
mov esi, 1
shl esi, cl
xor edi, edi
test esi, esi
jle short loc_7d4903
loc_7d48eb:
mov edx, dword ptr [ebx + 0178h]
mov eax, dword ptr [edx + edi*4]
push eax
push ebx
call near ptr sub_7dec70
add esp, 8
inc edi
cmp edi, esi
jl short loc_7d48eb
loc_7d4903:
mov ecx, dword ptr [ebx + 0178h]
push ecx
push ebx
call near ptr sub_7dec70
add esp, 8
loc_7d4913:
lea edx, [ebx + 074h]
push edx
call near ptr sub_7e1230
mov eax, dword ptr [ebx + 01F0h]
mov edx, dword ptr [ebx + 040h]
mov ebp, dword ptr [ebx + 048h]
mov ecx, 010h
mov esi, ebx
lea edi, [esp + 014h]
rep movsd
mov esi, dword ptr [ebx + 044h]
add esp, 4
mov dword ptr [esp + 058h], eax
mov ecx, 07Dh
xor eax, eax
mov edi, ebx
rep stosd
mov ecx, dword ptr [esp + 058h]
mov dword ptr [ebx + 044h], esi
mov dword ptr [ebx + 01F0h], ecx
mov ecx, 010h
lea esi, [esp + 010h]
mov edi, ebx
rep movsd
pop edi
mov dword ptr [ebx + 048h], ebp
pop esi
mov dword ptr [ebx + 040h], edx
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
