.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e730:byte
public _sub_402705
.text segment byte public use32 'CODE'
_sub_402705:
push ecx
push edx
push esi
push edi
push ebp
push ebx
call dword ptr ds:[unk_c9e730]
pop ebp
pop edi
pop esi
pop edx
pop ecx
ret
.text ends
end
