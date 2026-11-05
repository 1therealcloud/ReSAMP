.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?alloc_large@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z:near
extern ?alloc_small@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z:near
public ?alloc_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@HII@Z
public loc_5cedff
public loc_5cee09
public loc_5cee30
public loc_5cee3c
public loc_5cee60
public loc_5cee6a
public loc_5cee70
.text segment byte public use32 'CODE'
?alloc_sarray@D3DX@@YGPAPAEPAUjpeg_common_struct@1@HII@Z:
push ebx
mov ebx, dword ptr [esp + 010h]
xor edx, edx
mov eax, 03B9AC9F0h
div ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
mov ebp, dword ptr [esi + 4]
push edi
mov edi, eax
test edi, edi
jg short loc_5cedff
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 046h
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5cedff:
mov eax, dword ptr [esp + 020h]
cmp edi, eax
jl short loc_5cee09
mov edi, eax
loc_5cee09:
lea edx, [eax*4]
mov eax, dword ptr [esp + 018h]
push edx
push eax
push esi
mov dword ptr [ebp + 050h], edi
call near ptr ?alloc_small@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z
mov ebp, eax
mov eax, dword ptr [esp + 02Ch]
add esp, 0Ch
xor esi, esi
test eax, eax
jbe short loc_5cee70
mov edi, edi
loc_5cee30:
mov eax, dword ptr [esp + 020h]
sub eax, esi
cmp edi, eax
jb short loc_5cee3c
mov edi, eax
loc_5cee3c:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
mov ecx, edi
imul ecx, ebx
push ecx
push edx
push eax
call near ptr ?alloc_large@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z
add esp, 0Ch
test edi, edi
jbe short loc_5cee6a
mov ecx, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5cee60:
mov dword ptr [ebp + esi*4], eax
inc esi
add eax, ebx
dec ecx
jne short loc_5cee60
loc_5cee6a:
cmp esi, dword ptr [esp + 020h]
jb short loc_5cee30
loc_5cee70:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
