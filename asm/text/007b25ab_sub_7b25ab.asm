.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7af7a1:near
public sub_7b25ab
public loc_7b25d2
.text segment byte public use32 'CODE'
sub_7b25ab:
push esi
push 1
mov esi, ecx
call near ptr sub_7af7a1
test eax, eax
jl short loc_7b25d2
mov edx, dword ptr [esi + 0A0h]
lea eax, [esi + 0A4h]
mov ecx, dword ptr [eax]
mov esi, dword ptr [esp + 8]
mov dword ptr [edx + ecx*4], esi
inc dword ptr [eax]
xor eax, eax
loc_7b25d2:
pop esi
ret 4
.text ends
end
