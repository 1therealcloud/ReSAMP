.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?start_pass_prep@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z
public loc_5c76c5
.text segment byte public use32 'CODE'
?start_pass_prep@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z:
mov eax, dword ptr [esp + 8]
test eax, eax
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 0144h]
je short loc_5c76c5
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 4
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c76c5:
mov edx, dword ptr [esi + 020h]
mov dword ptr [edi + 018h], edx
mov dword ptr [edi + 01Ch], 0
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
