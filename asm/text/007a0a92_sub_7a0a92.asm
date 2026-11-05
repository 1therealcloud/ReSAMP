.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a0a92
public loc_7a0a9b
public loc_7a0ac1
public loc_7a0ac8
.text segment byte public use32 'CODE'
sub_7a0a92:
push edi
xor edi, edi
cmp dword ptr [ecx + 8], edi
jbe short loc_7a0ac8
push esi
loc_7a0a9b:
mov esi, dword ptr [ecx + 014h]
mov eax, dword ptr [esi + edi*4]
mov edx, dword ptr [eax + 024h]
cmp edx, -1
je short loc_7a0ac1
shl edx, 2
mov esi, dword ptr [edx + esi*1]
mov esi, dword ptr [esi + 8]
mov dword ptr [eax + 8], esi
mov esi, dword ptr [ecx + 014h]
mov edx, dword ptr [esi + edx*1]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [eax + 0Ch], edx
loc_7a0ac1:
inc edi
cmp edi, dword ptr [ecx + 8]
jb short loc_7a0a9b
pop esi
loc_7a0ac8:
xor eax, eax
pop edi
ret
.text ends
end
