.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z14RwMatrixUpdateP11RwMatrixTag
.text segment byte public use32 'CODE'
_Z14RwMatrixUpdateP11RwMatrixTag:
mov eax, dword ptr [esp + 4]
and dword ptr [eax + 0Ch], 0FFFDFFFCh
ret
db 090h,090h,090h,090h
.text ends
end
