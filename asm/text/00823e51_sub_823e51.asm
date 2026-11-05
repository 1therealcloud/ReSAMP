.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_file2:near
extern unk_c9c418:byte
public sub_823e51
.text segment byte public use32 'CODE'
sub_823e51:
mov eax, dword ptr ds:[unk_c9c418]
push dword ptr [eax + esi*4]
push esi
call near ptr __unlock_file2
pop ecx
pop ecx
ret
.text ends
end
