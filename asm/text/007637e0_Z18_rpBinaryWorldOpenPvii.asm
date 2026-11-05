.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c94c24:byte
public _Z18_rpBinaryWorldOpenPvii
.text segment byte public use32 'CODE'
_Z18_rpBinaryWorldOpenPvii:
mov eax, dword ptr ds:[unk_c94c24]
inc eax
mov dword ptr ds:[unk_c94c24], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
