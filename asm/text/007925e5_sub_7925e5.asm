.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7925e5
public loc_7925ed
.text segment byte public use32 'CODE'
sub_7925e5:
mov eax, dword ptr [ecx + 010h]
test eax, eax
jne short loc_7925ed
ret
loc_7925ed:
mov eax, dword ptr [eax + 8]
ret
.text ends
end
