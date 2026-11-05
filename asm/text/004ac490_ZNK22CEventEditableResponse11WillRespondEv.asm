.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK22CEventEditableResponse11WillRespondEv
.text segment byte public use32 'CODE'
_ZNK22CEventEditableResponse11WillRespondEv:
xor eax, eax
cmp word ptr [ecx + 0Eh], 0C8h
setne al
ret
db 090h,090h,090h,090h
.text ends
end
