.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7ad12b:near
extern unk_881678:byte
public sub_7a7d69
public loc_7a7d85
.text segment byte public use32 'CODE'
sub_7a7d69:
push esi
mov esi, ecx
mov dword ptr [esi], offset unk_881678
call near ptr sub_7ad12b
test byte ptr [esp + 8], 1
je short loc_7a7d85
push esi
call near ptr _ZdlPv
pop ecx
loc_7a7d85:
mov eax, esi
pop esi
ret 4
.text ends
end
