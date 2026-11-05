.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?pre_process_data@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAIIPAPAPAE2I@Z:near
extern ?start_pass_prep@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z:near
public ?jinit_c_prep_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c793e
public loc_5c7977
public loc_5c79a0
public loc_5c79d6
.text segment byte public use32 'CODE'
?jinit_c_prep_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
mov al, byte ptr [esp + 8]
test al, al
push esi
mov esi, dword ptr [esp + 8]
je short loc_5c793e
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 4
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c793e:
mov edx, dword ptr [esi + 4]
push 020h
push 1
push esi
call dword ptr [edx]
mov dword ptr [esi + 0144h], eax
mov dword ptr [eax], offset ?start_pass_prep@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z
mov ecx, dword ptr [esi + 0154h]
mov dl, byte ptr [ecx + 8]
add esp, 0Ch
test dl, dl
je short loc_5c7977
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 030h
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
pop esi
ret
loc_5c7977:
mov dword ptr [eax + 4], offset ?pre_process_data@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAIIPAPAPAE2I@Z
mov edx, dword ptr [esi + 03Ch]
mov ecx, dword ptr [esi + 044h]
push ebp
xor ebp, ebp
test edx, edx
jle short loc_5c79d6
push ebx
push edi
lea edi, [ecx + 8]
lea ebx, [eax + 8]
jmp short loc_5c79a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5c79a0:
mov eax, dword ptr [edi + 014h]
imul eax, dword ptr [esi + 0D8h]
mov edx, dword ptr [esi + 0DCh]
push edx
shl eax, 3
cdq
idiv dword ptr [edi]
mov ecx, dword ptr [esi + 4]
push eax
push 1
push esi
call dword ptr [ecx + 8]
add esp, 010h
mov dword ptr [ebx], eax
mov eax, dword ptr [esi + 03Ch]
inc ebp
add ebx, 4
add edi, 054h
cmp ebp, eax
jl short loc_5c79a0
pop edi
pop ebx
loc_5c79d6:
pop ebp
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
