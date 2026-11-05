.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_781ed0:near
extern unk_87aef0:byte
public sub_7838b3
public loc_7838cf
.text segment byte public use32 'CODE'
sub_7838b3:
push esi
mov esi, ecx
mov dword ptr [esi], offset unk_87aef0
call near ptr sub_781ed0
test byte ptr [esp + 8], 1
je short loc_7838cf
push esi
call near ptr _ZdlPv
pop ecx
loc_7838cf:
mov eax, esi
pop esi
ret 4
.text ends
end
