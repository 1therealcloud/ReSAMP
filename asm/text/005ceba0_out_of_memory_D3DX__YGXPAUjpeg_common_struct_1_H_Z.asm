.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?out_of_memory@D3DX@@YGXPAUjpeg_common_struct@1@H@Z
.text segment byte public use32 'CODE'
?out_of_memory@D3DX@@YGXPAUjpeg_common_struct@1@H@Z:
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 036h
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 4]
mov dword ptr [edx + 018h], ecx
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], eax
jmp dword ptr [edx]
db 090h,090h,090h,090h,090h,090h
.text ends
end
