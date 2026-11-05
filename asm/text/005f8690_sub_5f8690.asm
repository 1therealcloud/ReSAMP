.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f8690
public loc_5f86a2
public loc_5f86b4
.text segment byte public use32 'CODE'
sub_5f8690:
push esi
lea esi, [ecx + 014Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
xor eax, eax
xor ecx, ecx
mov edx, esi
loc_5f86a2:
cmp dword ptr [edx], edi
je short loc_5f86b4
inc ecx
add edx, 014h
cmp ecx, 8
jl short loc_5f86a2
pop edi
pop esi
ret 4
loc_5f86b4:
lea eax, [ecx + ecx*4]
mov eax, dword ptr [esi + eax*4 + 4]
pop edi
pop esi
ret 4
.text ends
end
