.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?null_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
public loc_5c3690
public loc_5c3696
public loc_5c36b2
public loc_5c36be
public loc_5c36c8
public loc_5c36ea
.text segment byte public use32 'CODE'
?null_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 03Ch]
push edi
mov edi, dword ptr [eax + 01Ch]
mov eax, dword ptr [esp + 018h]
dec eax
js short loc_5c36ea
mov ecx, dword ptr [esp + 014h]
shl ecx, 2
push ebx
inc eax
push ebp
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 010h], ecx
mov eax, 4
push esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c3690:
xor ebp, ebp
test edx, edx
jle short loc_5c36c8
loc_5c3696:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esp + 01Ch]
mov eax, dword ptr [eax + ebp*4]
mov esi, dword ptr [esp + 014h]
mov esi, dword ptr [esi + eax*1]
xor eax, eax
test edi, edi
jbe short loc_5c36be
add ecx, ebp
loc_5c36b2:
mov bl, byte ptr [ecx]
add ecx, edx
mov byte ptr [eax + esi*1], bl
inc eax
cmp eax, edi
jb short loc_5c36b2
loc_5c36be:
inc ebp
cmp ebp, edx
jl short loc_5c3696
mov eax, 4
loc_5c36c8:
mov ebx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 024h]
add ebx, eax
add esi, eax
dec ecx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 024h], ecx
jne short loc_5c3690
pop esi
pop ebp
pop ebx
loc_5c36ea:
pop edi
ret
db 090h,090h,090h,090h
.text ends
end
