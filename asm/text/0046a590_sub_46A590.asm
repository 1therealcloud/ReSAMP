.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_964e08:byte
public _sub_46A590
.text segment byte public use32 'CODE'
_sub_46A590:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*4]
mov dl, byte ptr [eax*4 + unk_964e08]
xor ecx, ecx
cmp dl, 1
sete cl
mov al, cl
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
