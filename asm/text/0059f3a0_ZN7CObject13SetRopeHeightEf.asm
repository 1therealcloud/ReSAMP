.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes8FindRopeEj:near
extern unk_b76bd4:byte
public _ZN7CObject13SetRopeHeightEf
.text segment byte public use32 'CODE'
_ZN7CObject13SetRopeHeightEf:
push ecx
call near ptr _ZN6CRopes8FindRopeEj
imul eax, eax, 0328h
mov ecx, dword ptr [esp + 8]
add esp, 4
mov dword ptr [eax + unk_b76bd4], ecx
ret 4
db 090h,090h,090h,090h
.text ends
end
