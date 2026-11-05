.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_c403d8:byte
extern unk_c4a034:byte
extern unk_c4ac34:byte
public _ZN8CShadows19UpdateStaticShadowsEv
public loc_707f48
public loc_707f68
public loc_707f80
public loc_707f88
public loc_707f8b
public loc_707f90
.text segment byte public use32 'CODE'
_ZN8CShadows19UpdateStaticShadowsEv:
push ebx
mov ecx, offset unk_c4a034
xor ebx, ebx
loc_707f48:
cmp dword ptr [ecx], ebx
je short loc_707f90
cmp byte ptr [ecx + 036h], bl
jne short loc_707f90
cmp byte ptr [ecx + 038h], bl
je short loc_707f68
mov eax, dword ptr [ecx + 4]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 01388h
cmp edx, eax
jbe short loc_707f90
loc_707f68:
mov eax, dword ptr [ecx]
cmp eax, ebx
je short loc_707f8b
mov edx, dword ptr ds:[unk_c403d8]
mov dword ptr ds:[unk_c403d8], eax
cmp dword ptr [eax + 054h], ebx
je short loc_707f88
mov edi, edi
loc_707f80:
mov eax, dword ptr [eax + 054h]
cmp dword ptr [eax + 054h], ebx
jne short loc_707f80
loc_707f88:
mov dword ptr [eax + 054h], edx
loc_707f8b:
mov dword ptr [ecx], ebx
mov dword ptr [ecx - 4], ebx
loc_707f90:
mov byte ptr [ecx + 036h], bl
add ecx, 040h
cmp ecx, offset unk_c4ac34
jl short loc_707f48
pop ebx
ret
.text ends
end
