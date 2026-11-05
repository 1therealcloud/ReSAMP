.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?atIndex@?$CPool@VCObject@@@@QAEPAVCObject@@I@Z
public loc_404882
.text segment byte public use32 'CODE'
?atIndex@?$CPool@VCObject@@@@QAEPAVCObject@@I@Z:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_404882
xor eax, eax
ret 4
loc_404882:
mov edx, dword ptr [ecx]
imul eax, eax, 019Ch
add eax, edx
ret 4
db 090h
.text ends
end
