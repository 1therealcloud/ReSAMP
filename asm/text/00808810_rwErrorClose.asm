.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9a6f4:byte
public __rwErrorClose
.text segment byte public use32 'CODE'
__rwErrorClose:
mov eax, dword ptr ds:[unk_c9a6f4]
dec eax
mov dword ptr ds:[unk_c9a6f4], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
