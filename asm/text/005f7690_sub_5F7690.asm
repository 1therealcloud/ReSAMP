.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5F7690
public loc_5f76a1
public loc_5f76b3
.text segment byte public use32 'CODE'
_sub_5F7690:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
or eax, 0FFFFFFFFh
xor ecx, ecx
mov edx, edi
loc_5f76a1:
cmp dword ptr [edx], esi
je short loc_5f76b3
inc ecx
add edx, 014h
cmp ecx, 8
jl short loc_5f76a1
pop edi
pop esi
ret 8
loc_5f76b3:
lea eax, [ecx + ecx*4]
mov eax, dword ptr [edi + eax*4 + 8]
pop edi
pop esi
ret 8
db 090h
.text ends
end
