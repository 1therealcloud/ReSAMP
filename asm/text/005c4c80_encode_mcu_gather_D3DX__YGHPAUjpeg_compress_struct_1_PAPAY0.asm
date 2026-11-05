.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?htest_one_block@D3DX@@YGXPAUjpeg_compress_struct@1@PAFHQAJ2@Z:near
public ?encode_mcu_gather@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAY0EA@F@Z
public loc_5c4cb0
public loc_5c4cc4
public loc_5c4ccd
public loc_5c4cd0
public loc_5c4cf0
public loc_5c4d46
.text segment byte public use32 'CODE'
?encode_mcu_gather@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAY0EA@F@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 0BCh]
test eax, eax
push edi
mov edi, dword ptr [esi + 015Ch]
je short loc_5c4cd0
mov eax, dword ptr [edi + 024h]
test eax, eax
jne short loc_5c4ccd
mov ecx, dword ptr [esi + 0E4h]
xor eax, eax
test ecx, ecx
jle short loc_5c4cc4
lea ecx, [edi + 014h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c4cb0:
mov dword ptr [ecx], 0
mov edx, dword ptr [esi + 0E4h]
inc eax
add ecx, 4
cmp eax, edx
jl short loc_5c4cb0
loc_5c4cc4:
mov eax, dword ptr [esi + 0BCh]
mov dword ptr [edi + 024h], eax
loc_5c4ccd:
dec dword ptr [edi + 024h]
loc_5c4cd0:
mov eax, dword ptr [esi + 0100h]
xor ebx, ebx
test eax, eax
jle short loc_5c4d46
lea ecx, [esi + 0104h]
mov dword ptr [esp + 010h], ecx
push ebp
jmp short loc_5c4cf0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c4cf0:
mov edx, dword ptr [esp + 014h]
mov ebp, dword ptr [edx]
mov eax, dword ptr [esi + ebp*4 + 0E8h]
mov ecx, dword ptr [eax + 018h]
mov edx, dword ptr [edi + ecx*4 + 05Ch]
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [edi + eax*4 + 04Ch]
push edx
mov edx, dword ptr [ecx + ebx*4]
mov ecx, dword ptr [edi + ebp*4 + 014h]
push edx
push esi
call near ptr ?htest_one_block@D3DX@@YGXPAUjpeg_compress_struct@1@PAFHQAJ2@Z
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [eax + ebx*4]
movsx edx, word ptr [ecx]
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
mov dword ptr [edi + ebp*4 + 014h], edx
mov eax, dword ptr [esi + 0100h]
inc ebx
add ecx, 4
cmp ebx, eax
mov dword ptr [esp + 014h], ecx
jl short loc_5c4cf0
pop ebp
loc_5c4d46:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
