.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
public dummy_4CEB70
.text segment byte public use32 'CODE'
dummy_4CEB70:
or byte ptr [ecx + 02Eh], 1
jmp near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
