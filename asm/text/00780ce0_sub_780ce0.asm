.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_780bbb:near
public sub_780ce0
public loc_780d00
.text segment byte public use32 'CODE'
sub_780ce0:
push esi
push dword ptr [esp + 8]
mov esi, ecx
call near ptr sub_780bbb
test eax, eax
jl short loc_780d00
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
add ecx, eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], ecx
xor eax, eax
loc_780d00:
pop esi
ret 4
.text ends
end
