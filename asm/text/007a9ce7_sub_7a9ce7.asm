.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b25ab:near
public sub_7a9ce7
public loc_7a9cfc
public loc_7a9d12
public loc_7a9d14
.text segment byte public use32 'CODE'
sub_7a9ce7:
push esi
mov esi, ecx
cmp dword ptr [esi + 0ECh], 0
je short loc_7a9d14
mov eax, dword ptr [esi + 030h]
and eax, 07FFFFFFFh
push eax
loc_7a9cfc:
call near ptr sub_7b25ab
test eax, eax
jl short loc_7a9d12
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7a9d12
xor eax, eax
loc_7a9d12:
pop esi
ret
loc_7a9d14:
push dword ptr [esi + 030h]
jmp short loc_7a9cfc
.text ends
end
