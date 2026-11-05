.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z:near
public ?pre_process_data@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAIIPAPAPAE2I@Z
public loc_5c7733
public loc_5c7760
public loc_5c77c0
public loc_5c77e5
public loc_5c7805
public loc_5c7824
public loc_5c782d
public loc_5c785f
public loc_5c786e
public loc_5c7886
public loc_5c78a0
public loc_5c78d0
public loc_5c78d4
public loc_5c78f0
public loc_5c790b
public loc_5c7911
public loc_5c7913
.text segment byte public use32 'CODE'
?pre_process_data@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAIIPAPAPAE2I@Z:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
sub esp, 010h
cmp ecx, eax
push ebp
mov ebp, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [ebp + 0144h]
jae near ptr loc_5c7913
push ebx
push esi
loc_5c7733:
mov ebx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
cmp dword ptr [ebx], edx
jae near ptr loc_5c7911
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esp + 030h]
mov esi, dword ptr [ebp + 0DCh]
mov edx, dword ptr [edi + 01Ch]
sub eax, ecx
sub esi, edx
cmp esi, eax
jb short loc_5c7760
mov esi, eax
loc_5c7760:
mov eax, dword ptr [edi + 01Ch]
mov edx, dword ptr [ebp + 0150h]
push esi
push eax
lea eax, [edi + 8]
push eax
mov eax, dword ptr [esp + 034h]
lea ecx, [eax + ecx*4]
push ecx
push ebp
call dword ptr [edx + 4]
mov eax, dword ptr [esp + 040h]
add dword ptr [eax], esi
mov edx, dword ptr [edi + 01Ch]
mov ecx, dword ptr [edi + 018h]
add edx, esi
add esp, 014h
sub ecx, esi
mov dword ptr [edi + 01Ch], edx
mov eax, edx
mov dword ptr [edi + 018h], ecx
jne near ptr loc_5c782d
cmp eax, dword ptr [ebp + 0DCh]
jge near ptr loc_5c782d
mov eax, dword ptr [ebp + 03Ch]
test eax, eax
mov dword ptr [esp + 024h], 0
jle short loc_5c7824
lea eax, [edi + 8]
mov dword ptr [esp + 010h], eax
mov edi, edi
loc_5c77c0:
mov eax, dword ptr [ebp + 0DCh]
mov esi, dword ptr [edi + 01Ch]
cmp esi, eax
mov edx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [esp + 010h]
mov ebx, dword ptr [ecx]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 014h], edx
jge short loc_5c7805
lea edx, [esi - 1]
mov dword ptr [esp + 018h], edx
loc_5c77e5:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
push eax
push 1
push esi
push ebx
push ecx
push ebx
call near ptr ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z
mov eax, dword ptr [esp + 034h]
add esp, 018h
inc esi
cmp esi, eax
jl short loc_5c77e5
loc_5c7805:
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp + 03Ch]
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 010h], edx
jl short loc_5c77c0
mov ebx, dword ptr [esp + 038h]
loc_5c7824:
mov edx, dword ptr [ebp + 0DCh]
mov dword ptr [edi + 01Ch], edx
loc_5c782d:
mov eax, dword ptr [edi + 01Ch]
cmp eax, dword ptr [ebp + 0DCh]
jne short loc_5c785f
mov edx, dword ptr [ebx]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [ebp + 0154h]
push edx
push eax
push 0
lea eax, [edi + 8]
push eax
push ebp
call dword ptr [ecx + 4]
mov dword ptr [edi + 01Ch], 0
mov eax, dword ptr [ebx]
add esp, 014h
inc eax
mov dword ptr [ebx], eax
loc_5c785f:
mov eax, dword ptr [edi + 018h]
test eax, eax
jne short loc_5c786e
mov ecx, dword ptr [ebx]
cmp ecx, dword ptr [esp + 03Ch]
jb short loc_5c7886
loc_5c786e:
mov eax, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
cmp dword ptr [eax], edx
jb near ptr loc_5c7733
pop esi
pop ebx
pop edi
pop ebp
add esp, 010h
ret
loc_5c7886:
mov eax, dword ptr [ebp + 03Ch]
test eax, eax
mov edx, dword ptr [ebp + 044h]
mov dword ptr [esp + 024h], 0
jle short loc_5c790b
add edx, 0Ch
mov dword ptr [esp + 02Ch], edx
nop
loc_5c78a0:
mov ecx, dword ptr [edx]
mov eax, dword ptr [ebx]
mov edi, dword ptr [esp + 024h]
imul eax, ecx
mov ebx, dword ptr [edx + 010h]
mov esi, ecx
imul esi, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 034h]
mov ecx, dword ptr [ecx + edi*4]
shl ebx, 3
cmp eax, esi
mov dword ptr [esp + 030h], ecx
mov edi, eax
jge short loc_5c78f0
dec eax
mov dword ptr [esp + 01Ch], eax
jmp short loc_5c78d4
loc_5c78d0:
mov ecx, dword ptr [esp + 030h]
loc_5c78d4:
mov edx, dword ptr [esp + 01Ch]
push ebx
push 1
push edi
push ecx
push edx
push ecx
call near ptr ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z
add esp, 018h
inc edi
cmp edi, esi
jl short loc_5c78d0
mov edx, dword ptr [esp + 02Ch]
loc_5c78f0:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [ebp + 03Ch]
mov ebx, dword ptr [esp + 038h]
inc eax
add edx, 054h
cmp eax, ecx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 02Ch], edx
jl short loc_5c78a0
loc_5c790b:
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ebx], eax
loc_5c7911:
pop esi
pop ebx
loc_5c7913:
pop edi
pop ebp
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
