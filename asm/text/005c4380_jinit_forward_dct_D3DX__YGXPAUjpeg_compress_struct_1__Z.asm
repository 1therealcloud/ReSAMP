.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?forward_DCT_float@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAEPAY0EA@FIII@Z:near
extern ?jpeg_fdct_float@D3DX@@YGXPAM@Z:near
extern ?start_pass_fdctmgr@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
public ?jinit_forward_dct@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c43bf
public loc_5c43cd
public loc_5c43e0
.text segment byte public use32 'CODE'
?jinit_forward_dct@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push edi
push 030h
push 1
push esi
call dword ptr [eax]
mov edi, eax
mov dword ptr [esi + 0158h], edi
mov dword ptr [edi], offset ?start_pass_fdctmgr@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov eax, dword ptr [esi + 0B8h]
add esp, 0Ch
sub eax, 2
je short loc_5c43bf
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 030h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
jmp short loc_5c43cd
loc_5c43bf:
mov dword ptr [edi + 4], offset ?forward_DCT_float@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAEPAY0EA@FIII@Z
mov dword ptr [edi + 01Ch], offset ?jpeg_fdct_float@D3DX@@YGXPAM@Z
loc_5c43cd:
lea eax, [edi + 020h]
pop edi
mov ecx, 4
xor edx, edx
pop esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c43e0:
mov dword ptr [eax - 014h], edx
mov dword ptr [eax], edx
add eax, 4
dec ecx
jne short loc_5c43e0
ret
db 090h,090h,090h,090h
.text ends
end
