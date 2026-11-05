.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e6dc:byte
public _sub_403396
.text segment byte public use32 'CODE'
_sub_403396:
push ecx
push edx
mov ebx, eax
mov eax, 0Ah
push eax
push ebx
call dword ptr ds:[unk_c9e6dc]
pop edx
pop ecx
ret
.text ends
end
