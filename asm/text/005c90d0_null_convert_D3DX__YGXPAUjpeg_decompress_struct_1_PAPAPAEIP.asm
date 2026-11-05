.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?null_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
public loc_5c90f6
public loc_5c9100
public loc_5c9116
public loc_5c9124
public loc_5c9129
public loc_5c9144
.text segment byte public use32 'CODE'
?null_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:
push ecx
mov eax, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [eax + 024h]
push edi
mov edi, dword ptr [eax + 05Ch]
mov eax, dword ptr [esp + 020h]
dec eax
mov dword ptr [esp + 8], edi
js short loc_5c9144
mov edx, dword ptr [esp + 018h]
shl edx, 2
inc eax
push ebx
mov dword ptr [esp + 014h], eax
push esi
loc_5c90f6:
xor esi, esi
test ebp, ebp
jle short loc_5c9129
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5c9100:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax + esi*4]
mov eax, dword ptr [esp + 024h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [edx + ecx*1]
add eax, esi
test edi, edi
jbe short loc_5c9124
loc_5c9116:
mov bl, byte ptr [ecx]
mov byte ptr [eax], bl
inc ecx
add eax, ebp
dec edi
jne short loc_5c9116
mov edi, dword ptr [esp + 010h]
loc_5c9124:
inc esi
cmp esi, ebp
jl short loc_5c9100
loc_5c9129:
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 018h]
add ecx, 4
add edx, 4
dec eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 018h], eax
jne short loc_5c90f6
pop esi
pop ebx
loc_5c9144:
pop edi
pop ebp
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
