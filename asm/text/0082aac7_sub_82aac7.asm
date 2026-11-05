.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ExitProcess@4:byte
public sub_82aac7
.text segment byte public use32 'CODE'
sub_82aac7:
or dword ptr [ebp - 4], 0FFFFFFFFh
push 3
call dword ptr ds:[__imp__ExitProcess@4]
int 3
.text ends
end
