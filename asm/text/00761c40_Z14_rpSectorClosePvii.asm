.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c94c0c:byte
public _Z14_rpSectorClosePvii
.text segment byte public use32 'CODE'
_Z14_rpSectorClosePvii:
mov eax, dword ptr ds:[unk_c94c0c]
dec eax
mov dword ptr ds:[unk_c94c0c], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
