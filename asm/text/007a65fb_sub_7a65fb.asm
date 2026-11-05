.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b25ab:near
public sub_7a65fb
public loc_7a6617
.text segment byte public use32 'CODE'
sub_7a65fb:
push esi
mov esi, ecx
push dword ptr [esi + 030h]
call near ptr sub_7b25ab
test eax, eax
jl short loc_7a6617
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7a6617
xor eax, eax
loc_7a6617:
pop esi
ret
.text ends
end
