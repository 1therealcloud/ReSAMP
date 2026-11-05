.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_get_small@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z:near
extern unk_86b7f8:byte
extern unk_86b800:byte
public ?alloc_small@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z
public loc_5cebf5
public loc_5cec09
public loc_5cec16
public loc_5cec2c
public loc_5cec40
public loc_5cec51
public loc_5cec61
public loc_5cec68
public loc_5cec75
public loc_5cec86
public loc_5ceca7
public loc_5cecb8
public loc_5ceced
public loc_5cecf0
.text segment byte public use32 'CODE'
?alloc_small@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z:
push ebx
mov ebx, dword ptr [esp + 010h]
cmp ebx, 03B9AC9F0h
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 4]
mov dword ptr [esp + 014h], eax
jbe short loc_5cebf5
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 014h], 036h
mov edx, dword ptr [edi]
mov dword ptr [edx + 018h], 1
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5cebf5:
mov eax, ebx
and eax, 7
jbe short loc_5cec09
mov ecx, 8
sub ecx, eax
add ebx, ecx
mov dword ptr [esp + 01Ch], ebx
loc_5cec09:
mov esi, dword ptr [esp + 018h]
test esi, esi
jl short loc_5cec16
cmp esi, 2
jl short loc_5cec2c
loc_5cec16:
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], 0Eh
mov eax, dword ptr [edi]
mov dword ptr [eax + 018h], esi
mov ecx, dword ptr [edi]
push edi
call dword ptr [ecx]
add esp, 4
loc_5cec2c:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx + esi*4 + 034h]
xor ebp, ebp
test eax, eax
je short loc_5cec51
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5cec40:
cmp dword ptr [eax + 8], ebx
jae near ptr loc_5cecf0
mov ebp, eax
mov eax, dword ptr [eax]
test eax, eax
jne short loc_5cec40
loc_5cec51:
add ebx, 010h
test ebp, ebp
jne short loc_5cec61
mov esi, dword ptr [esi*4 + unk_86b7f8]
jmp short loc_5cec68
loc_5cec61:
mov esi, dword ptr [esi*4 + unk_86b800]
loc_5cec68:
mov eax, 03B9ACA00h
sub eax, ebx
cmp esi, eax
jbe short loc_5cec75
mov esi, eax
loc_5cec75:
lea eax, [esi + ebx*1]
push eax
push edi
call near ptr ?jpeg_get_small@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z
add esp, 8
test eax, eax
jne short loc_5cecb8
loc_5cec86:
shr esi, 1
cmp esi, 032h
jae short loc_5ceca7
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 014h], 036h
mov edx, dword ptr [edi]
mov dword ptr [edx + 018h], 2
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5ceca7:
lea ecx, [esi + ebx*1]
push ecx
push edi
call near ptr ?jpeg_get_small@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z
add esp, 8
test eax, eax
je short loc_5cec86
loc_5cecb8:
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [ecx + 04Ch]
lea edx, [esi + ebx*1]
add edi, edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 04Ch], edi
add esi, edx
test ebp, ebp
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], esi
mov ebx, edx
jne short loc_5ceced
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + edx*4 + 034h], eax
jmp short loc_5cecf0
loc_5ceced:
mov dword ptr [ebp], eax
loc_5cecf0:
mov ecx, dword ptr [eax + 4]
lea edx, [ecx + eax*1 + 010h]
add ecx, ebx
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [eax + 8]
pop edi
pop esi
sub ecx, ebx
pop ebp
mov dword ptr [eax + 8], ecx
mov eax, edx
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
