.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?pass_startup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
.text segment byte public use32 'CODE'
?pass_startup@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 013Ch]
mov byte ptr [eax + 0Ch], 0
mov ecx, dword ptr [esi + 014Ch]
push esi
call dword ptr [ecx + 4]
mov edx, dword ptr [esi + 014Ch]
push esi
call dword ptr [edx + 8]
add esp, 8
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
