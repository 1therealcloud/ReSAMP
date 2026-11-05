.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?finish_pass_master@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c6a55
public loc_5c6a66
public loc_5c6a77
public loc_5c6a7a
.text segment byte public use32 'CODE'
?finish_pass_master@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 015Ch]
mov esi, dword ptr [edi + 013Ch]
push edi
call dword ptr [eax + 8]
mov eax, dword ptr [esi + 010h]
add esp, 4
sub eax, 0
je short loc_5c6a66
dec eax
je short loc_5c6a55
dec eax
jne short loc_5c6a7a
mov al, byte ptr [edi + 0B2h]
test al, al
je short loc_5c6a77
inc dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 014h]
inc eax
pop edi
mov dword ptr [esi + 010h], 1
mov dword ptr [esi + 014h], eax
pop esi
ret
loc_5c6a55:
mov eax, dword ptr [esi + 014h]
inc eax
pop edi
mov dword ptr [esi + 010h], 2
mov dword ptr [esi + 014h], eax
pop esi
ret
loc_5c6a66:
mov dword ptr [esi + 010h], 2
mov al, byte ptr [edi + 0B2h]
test al, al
jne short loc_5c6a7a
loc_5c6a77:
inc dword ptr [esi + 01Ch]
loc_5c6a7a:
mov eax, dword ptr [esi + 014h]
inc eax
pop edi
mov dword ptr [esi + 014h], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
