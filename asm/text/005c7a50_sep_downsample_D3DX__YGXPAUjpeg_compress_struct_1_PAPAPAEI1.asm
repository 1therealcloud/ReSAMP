.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?sep_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAPAEI1I@Z
public loc_5c7a95
public loc_5c7aa0
public loc_5c7ad8
.text segment byte public use32 'CODE'
?sep_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAPAEI1I@Z:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 03Ch]
test eax, eax
push ebp
mov ebp, dword ptr [ebx + 0154h]
push edi
mov edi, dword ptr [ebx + 044h]
mov dword ptr [esp + 018h], 0
jle short loc_5c7ad8
mov eax, dword ptr [esp + 020h]
lea ecx, [eax*4]
mov eax, dword ptr [esp + 024h]
push esi
mov esi, dword ptr [esp + 020h]
add ebp, 0Ch
sub eax, esi
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], eax
jmp short loc_5c7aa0
loc_5c7a95:
mov eax, dword ptr [esp + 010h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c7aa0:
mov edx, dword ptr [edi + 0Ch]
imul edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [eax + esi*1]
lea ecx, [eax + edx*4]
mov edx, dword ptr [esi]
push ecx
add edx, dword ptr [esp + 018h]
push edx
push edi
push ebx
call dword ptr [ebp]
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [ebx + 03Ch]
add esp, 010h
inc eax
add esi, 4
add ebp, 4
add edi, 054h
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
jl short loc_5c7a95
pop esi
loc_5c7ad8:
pop edi
pop ebp
pop ebx
add esp, 8
ret
db 090h
.text ends
end
