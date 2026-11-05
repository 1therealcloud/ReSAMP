.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c94c24:byte
public _Z19_rpBinaryWorldClosePvii
.text segment byte public use32 'CODE'
_Z19_rpBinaryWorldClosePvii:
mov eax, dword ptr ds:[unk_c94c24]
dec eax
mov dword ptr ds:[unk_c94c24], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
