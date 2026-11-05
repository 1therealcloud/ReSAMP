.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __nh_malloc:near
extern unk_c9adcc:byte
public _malloc
.text segment byte public use32 'CODE'
_malloc:
push dword ptr ds:[unk_c9adcc]
push dword ptr [esp + 8]
call near ptr __nh_malloc
pop ecx
pop ecx
ret
.text ends
end
