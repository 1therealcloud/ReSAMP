.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_977bc0:byte
public _ZN10CPhoneInfo23IsMessageBeingDisplayedEi
.text segment byte public use32 'CODE'
_ZN10CPhoneInfo23IsMessageBeingDisplayedEi:
mov eax, dword ptr [esp + 4]
imul eax, eax, 034h
lea ecx, [eax + ecx*1 + 8]
cmp dword ptr ds:[unk_977bc0], ecx
sete al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
