.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?start_pass_huff@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
public ?jinit_huff_encoder@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c5240
.text segment byte public use32 'CODE'
?jinit_huff_encoder@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push 06Ch
push 1
push esi
call dword ptr [eax]
mov dword ptr [esi + 015Ch], eax
add esp, 0Ch
mov dword ptr [eax], offset ?start_pass_huff@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
add eax, 02Ch
mov ecx, 4
xor edx, edx
pop esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c5240:
mov dword ptr [eax + 010h], edx
mov dword ptr [eax], edx
mov dword ptr [eax + 030h], edx
mov dword ptr [eax + 020h], edx
add eax, 4
dec ecx
jne short loc_5c5240
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
