.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?sep_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEPAIIPAPAE2I@Z
public loc_5cceb0
public loc_5ccee8
public loc_5cceef
public loc_5ccf03
public loc_5ccf16
public loc_5ccf5d
.text segment byte public use32 'CODE'
?sep_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEPAIIPAPAE2I@Z:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov ebx, dword ptr [edi + 01A0h]
mov eax, dword ptr [ebx + 02Ch]
cmp eax, dword ptr [edi + 0114h]
jl short loc_5cceef
mov eax, dword ptr [edi + 024h]
mov ecx, dword ptr [edi + 0C4h]
xor ebp, ebp
test eax, eax
mov dword ptr [esp + 014h], ecx
jle short loc_5ccee8
lea esi, [ebx + 0Ch]
nop
loc_5cceb0:
mov edx, dword ptr [esi + 028h]
mov eax, dword ptr [esp + 01Ch]
imul edx, dword ptr [eax]
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + ebp*4]
push esi
lea ecx, [eax + edx*4]
mov edx, dword ptr [esp + 018h]
push ecx
push edx
push edi
call dword ptr [esi + 010h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [edi + 024h]
add esp, 010h
inc ebp
add ecx, 054h
add esi, 4
cmp ebp, eax
mov dword ptr [esp + 014h], ecx
jl short loc_5cceb0
loc_5ccee8:
mov dword ptr [ebx + 02Ch], 0
loc_5cceef:
mov esi, dword ptr [edi + 0114h]
mov edx, dword ptr [ebx + 02Ch]
mov eax, dword ptr [ebx + 030h]
sub esi, edx
cmp esi, eax
jbe short loc_5ccf03
mov esi, eax
loc_5ccf03:
mov ebp, dword ptr [esp + 028h]
mov eax, dword ptr [ebp]
mov ecx, dword ptr [esp + 02Ch]
sub ecx, eax
cmp esi, ecx
jbe short loc_5ccf16
mov esi, ecx
loc_5ccf16:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [edi + 01A4h]
push esi
lea eax, [edx + eax*4]
mov edx, dword ptr [ebx + 02Ch]
push eax
push edx
lea eax, [ebx + 0Ch]
push eax
push edi
call dword ptr [ecx + 4]
add dword ptr [ebp], esi
mov edx, dword ptr [ebx + 030h]
mov ecx, dword ptr [ebx + 02Ch]
add ecx, esi
add esp, 014h
sub edx, esi
mov dword ptr [ebx + 030h], edx
mov dword ptr [ebx + 02Ch], ecx
mov eax, dword ptr [edi + 0114h]
pop edi
pop esi
mov ebx, ecx
pop ebp
cmp ebx, eax
pop ebx
jl short loc_5ccf5d
mov eax, dword ptr [esp + 0Ch]
inc dword ptr [eax]
loc_5ccf5d:
ret
db 090h,090h
.text ends
end
