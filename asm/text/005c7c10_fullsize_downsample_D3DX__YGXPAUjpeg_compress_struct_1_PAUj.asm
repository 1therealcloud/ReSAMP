.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?expand_right_edge@D3DX@@YGXPAPAEHII@Z:near
extern ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z:near
public ?fullsize_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z
.text segment byte public use32 'CODE'
?fullsize_downsample@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z:
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 0DCh]
push edi
mov edi, dword ptr [esp + 018h]
push eax
push ecx
push 0
push edi
push 0
push edx
call near ptr ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 0DCh]
shl ecx, 3
push ecx
push edx
push eax
push edi
call near ptr ?expand_right_edge@D3DX@@YGXPAPAEHII@Z
add esp, 028h
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
