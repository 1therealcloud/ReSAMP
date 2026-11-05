.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_784b73:near
extern unk_87b100:byte
public sub_7859fe
.text segment byte public use32 'CODE'
sub_7859fe:
push esi
mov esi, ecx
call near ptr sub_784b73
xor eax, eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 048h], eax
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 040h], eax
or eax, 0FFFFFFFFh
mov dword ptr [esi + 04Ch], eax
mov dword ptr [esi + 050h], eax
mov dword ptr [esi + 054h], eax
mov dword ptr [esi + 058h], eax
mov dword ptr [esi + 05Ch], eax
mov dword ptr [esi + 060h], eax
mov dword ptr [esi + 064h], eax
mov dword ptr [esi], offset unk_87b100
mov eax, esi
pop esi
ret
.text ends
end
