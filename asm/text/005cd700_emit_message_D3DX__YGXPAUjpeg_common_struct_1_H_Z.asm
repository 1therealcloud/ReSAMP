.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?emit_message@D3DX@@YGXPAUjpeg_common_struct@1@H@Z
public loc_5cd71c
public loc_5cd723
public loc_5cd728
public loc_5cd734
.text segment byte public use32 'CODE'
?emit_message@D3DX@@YGXPAUjpeg_common_struct@1@H@Z:
mov eax, dword ptr [esp + 8]
test eax, eax
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [ecx]
jge short loc_5cd728
mov eax, dword ptr [esi + 06Ch]
test eax, eax
je short loc_5cd71c
cmp dword ptr [esi + 068h], 3
jl short loc_5cd723
loc_5cd71c:
push ecx
call dword ptr [esi + 8]
add esp, 4
loc_5cd723:
inc dword ptr [esi + 06Ch]
pop esi
ret
loc_5cd728:
cmp dword ptr [esi + 068h], eax
jl short loc_5cd734
push ecx
call dword ptr [esi + 8]
add esp, 4
loc_5cd734:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
