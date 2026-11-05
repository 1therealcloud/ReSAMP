.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_78937f:near
extern sub_7ae2d1:near
public sub_7b00be
public loc_7b00f9
.text segment byte public use32 'CODE'
sub_7b00be:
push esi
push edi
mov esi, ecx
or eax, 0FFFFFFFFh
mov dword ptr [esi + 0CCh], eax
lea edi, [esi + 0D0h]
stosd
stosd
stosd
stosd
and dword ptr [esi + 0E0h], 0
and dword ptr [esi + 0E4h], 0
call near ptr sub_78937f
test eax, eax
jl short loc_7b00f9
mov ecx, esi
call near ptr sub_7ae2d1
test eax, eax
jl short loc_7b00f9
xor eax, eax
loc_7b00f9:
pop edi
pop esi
ret
.text ends
end
