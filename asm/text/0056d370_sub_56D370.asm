.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_56D2E0:near
extern nullsub_94:near
extern unk_b9b870:byte
public _sub_56D370
.text segment byte public use32 'CODE'
_sub_56D370:
mov eax, dword ptr [esp + 4]
push offset unk_b9b870
push eax
call near ptr _sub_56D2E0
add esp, 8
mov dword ptr [esp + 4], offset unk_b9b870
jmp near ptr nullsub_94
db 090h
.text ends
end
