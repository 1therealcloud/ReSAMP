.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_set_marker_processor@D3DX@@YGXPAUjpeg_decompress_struct@1@HP6GH0@Z@Z
public loc_5cc87e
public loc_5cc89a
.text segment byte public use32 'CODE'
?jpeg_set_marker_processor@D3DX@@YGXPAUjpeg_decompress_struct@1@HP6GH0@Z@Z:
mov ecx, dword ptr [esp + 8]
cmp ecx, 0FEh
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 0194h]
jne short loc_5cc87e
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + 018h], eax
ret
loc_5cc87e:
cmp ecx, 0E0h
jl short loc_5cc89a
cmp ecx, 0EFh
jg short loc_5cc89a
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + ecx*4 - 0364h], eax
ret
loc_5cc89a:
mov edx, dword ptr [eax]
mov dword ptr [edx + 014h], 044h
mov edx, dword ptr [eax]
mov dword ptr [edx + 018h], ecx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx]
pop ecx
ret
db 090h
.text ends
end
