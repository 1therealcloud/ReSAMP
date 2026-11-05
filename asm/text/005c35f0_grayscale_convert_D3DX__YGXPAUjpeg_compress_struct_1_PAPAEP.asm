.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?grayscale_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
public loc_5c3620
public loc_5c3637
public loc_5c3645
public loc_5c364e
.text segment byte public use32 'CODE'
?grayscale_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:
push ecx
mov eax, dword ptr [esp + 8]
push edi
mov edi, dword ptr [eax + 01Ch]
mov eax, dword ptr [eax + 024h]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [esp + 01Ch]
dec eax
js short loc_5c364e
mov edx, dword ptr [esp + 010h]
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
shl ebp, 2
inc eax
push esi
mov dword ptr [esp + 018h], eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c3620:
mov eax, dword ptr [esp + 020h]
mov eax, dword ptr [eax]
mov esi, dword ptr [eax + ebp*1]
mov ecx, dword ptr [edx]
add edx, 4
add ebp, 4
xor eax, eax
test edi, edi
jbe short loc_5c3645
loc_5c3637:
mov bl, byte ptr [ecx]
mov byte ptr [eax + esi*1], bl
add ecx, dword ptr [esp + 010h]
inc eax
cmp eax, edi
jb short loc_5c3637
loc_5c3645:
dec dword ptr [esp + 018h]
jne short loc_5c3620
pop esi
pop ebp
pop ebx
loc_5c364e:
pop edi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
