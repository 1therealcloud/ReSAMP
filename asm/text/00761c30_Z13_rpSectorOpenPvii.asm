.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c94c0c:byte
public _Z13_rpSectorOpenPvii
.text segment byte public use32 'CODE'
_Z13_rpSectorOpenPvii:
mov eax, dword ptr ds:[unk_c94c0c]
inc eax
mov dword ptr ds:[unk_c94c0c], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
