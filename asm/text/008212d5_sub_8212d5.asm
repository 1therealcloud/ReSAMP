.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0exception@@QAE@ABV0@@Z:near
extern unk_887da8:byte
public sub_8212d5
.text segment byte public use32 'CODE'
sub_8212d5:
push esi
push dword ptr [esp + 8]
mov esi, ecx
call near ptr ??0exception@@QAE@ABV0@@Z
mov dword ptr [esi], offset unk_887da8
mov eax, esi
pop esi
ret 4
.text ends
end
