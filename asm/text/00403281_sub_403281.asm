.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e687:byte
public _sub_403281
public loc_403296
.text segment byte public use32 'CODE'
_sub_403281:
push eax
push ebx
push ecx
push edx
push edi
call dword ptr ds:[unk_c9e687]
cmp eax, -1
jne short loc_403296
call near ptr _sub_4033B2
loc_403296:
ret
.text ends
end
