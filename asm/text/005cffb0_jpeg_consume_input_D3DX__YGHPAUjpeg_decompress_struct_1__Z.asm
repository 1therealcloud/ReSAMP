.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?default_decompress_parms@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?jpeg_consume_input@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
public loc_5cffd3
public loc_5cffee
public loc_5d0012
public loc_5d001a
public loc_5d0029
public loc_5d0042
public loc_5d0048
public loc_5d005c
.text segment byte public use32 'CODE'
?jpeg_consume_input@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
push edi
add eax, 0FFFFFF38h
xor edi, edi
cmp eax, 0Ah
db 077h,064h ; ja 0x5d0029
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x5d005c]
dd offset loc_5d005c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5d0048]
dd offset loc_5d0048
loc_5cffd3:
mov ecx, dword ptr [esi + 0190h]
push esi
call dword ptr [ecx + 4]
mov edx, dword ptr [esi + 018h]
push esi
call dword ptr [edx + 8]
add esp, 8
mov dword ptr [esi + 014h], 0C9h
loc_5cffee:
mov eax, dword ptr [esi + 0190h]
push esi
call dword ptr [eax]
mov edi, eax
add esp, 4
cmp edi, 1
jne short loc_5d0042
call near ptr ?default_decompress_parms@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
mov eax, edi
pop edi
mov dword ptr [esi + 014h], 0CAh
pop esi
ret
loc_5d0012:
pop edi
mov eax, 1
pop esi
ret
loc_5d001a:
mov ecx, dword ptr [esi + 0190h]
push esi
call dword ptr [ecx]
add esp, 4
pop edi
pop esi
ret
loc_5d0029:
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 014h
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [eax + 018h], ecx
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5d0042:
mov eax, edi
pop edi
pop esi
ret
nop
loc_5d0048:
dd offset loc_5cffd3
dd offset loc_5cffee
dd offset loc_5d0012
dd offset loc_5d001a
dd offset loc_5d0029
loc_5d005c:
db 00h,01h,02h,03h,03h,03h,03h,03h,03h,04h,03h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
