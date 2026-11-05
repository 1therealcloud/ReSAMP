.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
extern unk_887e80:byte
public sub_822e2f
public loc_822e44
.text segment byte public use32 'CODE'
sub_822e2f:
cmp dword ptr [ecx + 8], 0
mov dword ptr [ecx], offset unk_887e80
je short loc_822e44
push dword ptr [ecx + 4]
call near ptr _free
pop ecx
loc_822e44:
ret
.text ends
end
