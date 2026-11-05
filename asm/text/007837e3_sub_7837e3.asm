.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_781ed0:near
extern unk_87ae80:byte
public sub_7837e3
public loc_7837ff
.text segment byte public use32 'CODE'
sub_7837e3:
push esi
mov esi, ecx
mov dword ptr [esi], offset unk_87ae80
call near ptr sub_781ed0
test byte ptr [esp + 8], 1
je short loc_7837ff
push esi
call near ptr _ZdlPv
pop ecx
loc_7837ff:
mov eax, esi
pop esi
ret 4
.text ends
end
