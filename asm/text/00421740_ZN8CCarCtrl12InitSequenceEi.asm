.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern unk_969070:byte
extern unk_969074:byte
extern unk_969078:byte
public _ZN8CCarCtrl12InitSequenceEi
.text segment byte public use32 'CODE'
_ZN8CCarCtrl12InitSequenceEi:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_969078], eax
call near ptr _rand
cdq
idiv dword ptr ds:[unk_969078]
mov dword ptr ds:[unk_969074], edx
call near ptr _rand
shr al, 4
and al, 1
mov byte ptr ds:[unk_969070], al
ret
db 090h,090h,090h,090h,090h
.text ends
end
