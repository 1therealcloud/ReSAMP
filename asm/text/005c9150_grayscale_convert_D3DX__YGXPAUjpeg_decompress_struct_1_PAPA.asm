.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z:near
public ?grayscale_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
.text segment byte public use32 'CODE'
?grayscale_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 05Ch]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
push ecx
mov ecx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esp + 010h]
push 0
push eax
mov eax, dword ptr [edx]
push ecx
push eax
call near ptr ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
