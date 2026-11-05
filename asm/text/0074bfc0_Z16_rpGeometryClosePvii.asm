.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924e4:byte
public _Z16_rpGeometryClosePvii
.text segment byte public use32 'CODE'
_Z16_rpGeometryClosePvii:
mov eax, dword ptr ds:[unk_c924e4]
dec eax
mov dword ptr ds:[unk_c924e4], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
