.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0strstreambuf@@QAE@H@Z:near
extern unk_887d74:byte
public sub_8211be
.text segment byte public use32 'CODE'
sub_8211be:
push esi
push dword ptr [esp + 8]
mov esi, ecx
call near ptr ??0strstreambuf@@QAE@H@Z
mov dword ptr [esi], offset unk_887d74
mov eax, esi
pop esi
ret 4
.text ends
end
