.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern closesocket:near
public _ZN10CNetworkPC10DisconnectEi
.text segment byte public use32 'CODE'
_ZN10CNetworkPC10DisconnectEi:
mov eax, dword ptr [esp + 4]
push eax
call near ptr closesocket
mov eax, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
