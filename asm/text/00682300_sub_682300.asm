.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_682300
public loc_68230d
.text segment byte public use32 'CODE'
_sub_682300:
cmp byte ptr [ecx + 05Ah], 0FFh
jne short loc_68230d
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 05Ah], al
loc_68230d:
ret 4
.text ends
end
