.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?process_data_simple_main@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAII@Z:near
public ?start_pass_main@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z
public loc_5c5413
public loc_5c541a
.text segment byte public use32 'CODE'
?start_pass_main@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z:
mov ecx, dword ptr [esp + 4]
mov dl, byte ptr [ecx + 0B0h]
test dl, dl
mov eax, dword ptr [ecx + 0140h]
jne short loc_5c541a
mov edx, dword ptr [esp + 8]
test edx, edx
mov dword ptr [eax + 8], 0
mov dword ptr [eax + 0Ch], 0
mov byte ptr [eax + 010h], 0
mov dword ptr [eax + 014h], edx
je short loc_5c5413
mov eax, dword ptr [ecx]
mov dword ptr [eax + 014h], 4
mov edx, dword ptr [ecx]
push ecx
call dword ptr [edx]
add esp, 4
ret
loc_5c5413:
mov dword ptr [eax + 4], offset ?process_data_simple_main@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAII@Z
loc_5c541a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
