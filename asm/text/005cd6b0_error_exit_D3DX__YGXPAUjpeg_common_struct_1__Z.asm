.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_destroy@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
extern _exit:near
public ?error_exit@D3DX@@YGXPAUjpeg_common_struct@1@@Z
.text segment byte public use32 'CODE'
?error_exit@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push esi
call dword ptr [eax + 8]
push esi
call near ptr ?jpeg_destroy@D3DX@@YGXPAUjpeg_common_struct@1@@Z
add esp, 8
push 1
call near ptr _exit
db 05Eh,090h,090h,090h,090h
.text ends
end
