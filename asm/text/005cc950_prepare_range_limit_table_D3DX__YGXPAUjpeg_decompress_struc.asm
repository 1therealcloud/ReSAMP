.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?prepare_range_limit_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cc981
.text segment byte public use32 'CODE'
?prepare_range_limit_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push esi
push edi
push 0580h
mov esi, eax
mov eax, dword ptr [esi + 4]
push 1
push esi
call dword ptr [eax]
mov edx, eax
add edx, 0100h
add esp, 0Ch
mov ecx, 040h
xor eax, eax
lea edi, [edx - 0100h]
mov dword ptr [esi + 0120h], edx
rep stosd
loc_5cc981:
mov byte ptr [eax + edx*1], al
inc eax
cmp eax, 0FFh
jle short loc_5cc981
add edx, 080h
or eax, 0FFFFFFFFh
lea edi, [edx + 080h]
mov ecx, 060h
rep stosd
mov ecx, 060h
xor eax, eax
lea edi, [edx + 0200h]
rep stosd
mov esi, dword ptr [esi + 0120h]
lea edi, [edx + 0380h]
mov ecx, 020h
rep movsd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
