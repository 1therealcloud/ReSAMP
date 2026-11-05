.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?finish_output_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5cccaf
.text segment byte public use32 'CODE'
?finish_output_pass@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 04Ah]
test cl, cl
push esi
mov esi, dword ptr [eax + 0180h]
je short loc_5cccaf
mov ecx, dword ptr [eax + 01A8h]
push eax
call dword ptr [ecx + 8]
add esp, 4
loc_5cccaf:
inc dword ptr [esi + 0Ch]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
