.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ad0af:near
extern unk_881b00:byte
public sub_7aba41
.text segment byte public use32 'CODE'
sub_7aba41:
push esi
mov esi, ecx
call near ptr sub_7ad0af
and dword ptr [esi + 010Ch], 0
mov dword ptr [esi], offset unk_881b00
mov eax, esi
pop esi
ret
.text ends
end
