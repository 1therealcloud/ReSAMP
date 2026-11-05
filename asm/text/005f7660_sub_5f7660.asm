.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f7660
public loc_5f7670
public loc_5f7682
.text segment byte public use32 'CODE'
sub_5f7660:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
xor eax, eax
xor ecx, ecx
mov edx, esi
loc_5f7670:
cmp dword ptr [edx], edi
je short loc_5f7682
inc ecx
add edx, 014h
cmp ecx, 8
jl short loc_5f7670
pop edi
pop esi
ret 8
loc_5f7682:
lea eax, [ecx + ecx*4]
mov eax, dword ptr [esi + eax*4 + 4]
pop edi
pop esi
ret 8
db 090h,090h
.text ends
end
