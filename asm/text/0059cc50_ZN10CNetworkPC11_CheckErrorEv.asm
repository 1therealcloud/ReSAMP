.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern WSAGetLastError:near
public _ZN10CNetworkPC11_CheckErrorEv
.text segment byte public use32 'CODE'
_ZN10CNetworkPC11_CheckErrorEv:
jmp near ptr WSAGetLastError
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
