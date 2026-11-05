.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7850fa:near
extern unk_87b100:byte
public sub_785a3f
.text segment byte public use32 'CODE'
sub_785a3f:
push esi
mov esi, ecx
push dword ptr [esi + 048h]
mov dword ptr [esi], offset unk_87b100
call near ptr _ZdlPv
pop ecx
mov ecx, esi
pop esi
jmp near ptr sub_7850fa
.text ends
end
