.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public _getIfpAnimationByName
public loc_4d4320
public loc_4d432c
public loc_4d432e
.text segment byte public use32 'CODE'
_getIfpAnimationByName:
mov eax, dword ptr [esp + 4]
push esi
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edx + 014h]
mov edx, dword ptr [edx + 018h]
mov esi, eax
lea eax, [ecx + ecx*2]
add esp, 4
xor ecx, ecx
test edx, edx
lea eax, [eax*8 + _ZN12CAnimManager14ms_aAnimationsE]
jle short loc_4d432c
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4d4320:
cmp dword ptr [eax], esi
je short loc_4d432e
add eax, 018h
inc ecx
cmp ecx, edx
jl short loc_4d4320
loc_4d432c:
xor eax, eax
loc_4d432e:
pop esi
ret
.text ends
end
