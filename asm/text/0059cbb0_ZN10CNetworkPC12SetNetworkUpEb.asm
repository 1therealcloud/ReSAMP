.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CNetworkPC13sm_network_upE:byte
public _ZN10CNetworkPC12SetNetworkUpEb
.text segment byte public use32 'CODE'
_ZN10CNetworkPC12SetNetworkUpEb:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN10CNetworkPC13sm_network_upE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
