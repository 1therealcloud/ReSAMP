.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
.text segment byte public use32 'CODE'
_ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:
dec dword ptr [ecx + 088h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
