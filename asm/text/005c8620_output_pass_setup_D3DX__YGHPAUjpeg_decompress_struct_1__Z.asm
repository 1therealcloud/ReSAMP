.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?output_pass_setup@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5c8643
public loc_5c8650
public loc_5c866e
.text segment byte public use32 'CODE'
?output_pass_setup@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
cmp dword ptr [esi + 014h], 0CCh
je short loc_5c8643
mov eax, dword ptr [esi + 0180h]
push esi
call dword ptr [eax]
add esp, 4
mov dword ptr [esi + 078h], 0
mov dword ptr [esi + 014h], 0CCh
loc_5c8643:
mov ecx, dword ptr [esi + 0180h]
mov al, byte ptr [ecx + 8]
test al, al
je short loc_5c866e
loc_5c8650:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 030h
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
mov ecx, dword ptr [esi + 0180h]
mov al, byte ptr [ecx + 8]
add esp, 4
test al, al
jne short loc_5c8650
loc_5c866e:
mov cl, byte ptr [esi + 041h]
xor edx, edx
test cl, cl
setne dl
mov al, 1
add edx, 0CDh
mov dword ptr [esi + 014h], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
