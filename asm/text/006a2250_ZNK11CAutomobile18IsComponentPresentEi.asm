.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CAutomobile18IsComponentPresentEi
.text segment byte public use32 'CODE'
_ZNK11CAutomobile18IsComponentPresentEi:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + eax*4 + 0648h]
test edx, edx
setne al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
