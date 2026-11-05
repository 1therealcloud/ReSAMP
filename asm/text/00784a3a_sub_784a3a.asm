.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781eb6:near
extern unk_87b0e0:byte
public sub_784a3a
.text segment byte public use32 'CODE'
sub_784a3a:
push esi
push 012h
mov esi, ecx
call near ptr sub_781eb6
xor eax, eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi], offset unk_87b0e0
mov dword ptr [esi + 020h], 0F0000h
mov dword ptr [esi + 024h], 0E40000h
mov eax, esi
pop esi
ret
.text ends
end
