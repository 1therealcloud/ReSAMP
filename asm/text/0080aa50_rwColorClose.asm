.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9a728:byte
public __rwColorClose
.text segment byte public use32 'CODE'
__rwColorClose:
mov eax, dword ptr ds:[unk_c9a728]
dec eax
mov dword ptr ds:[unk_c9a728], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
