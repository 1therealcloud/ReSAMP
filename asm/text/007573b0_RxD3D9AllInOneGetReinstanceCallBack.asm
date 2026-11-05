.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxD3D9AllInOneGetReinstanceCallBack
.text segment byte public use32 'CODE'
_RxD3D9AllInOneGetReinstanceCallBack:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 014h]
mov eax, dword ptr [ecx + 4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
