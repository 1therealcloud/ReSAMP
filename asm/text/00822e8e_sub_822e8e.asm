.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0exception@@QAE@ABQBD@Z:near
extern unk_887eac:byte
public sub_822e8e
.text segment byte public use32 'CODE'
sub_822e8e:
push esi
lea eax, [esp + 8]
push eax
mov esi, ecx
call near ptr ??0exception@@QAE@ABQBD@Z
mov dword ptr [esi], offset unk_887eac
mov eax, esi
pop esi
ret 4
.text ends
end
