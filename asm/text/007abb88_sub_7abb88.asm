.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7af7a1:near
public sub_7abb88
public loc_7abbb8
.text segment byte public use32 'CODE'
sub_7abb88:
push esi
push 2
mov esi, ecx
call near ptr sub_7af7a1
test eax, eax
jl short loc_7abbb8
mov edx, dword ptr [esi + 0A0h]
lea eax, [esi + 0A4h]
mov ecx, dword ptr [eax]
mov esi, dword ptr [esp + 8]
mov dword ptr [edx + ecx*4], esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [edx + ecx*4 + 4], esi
add dword ptr [eax], 2
xor eax, eax
loc_7abbb8:
pop esi
ret 8
.text ends
end
