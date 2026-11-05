.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CNetworkPC13sm_network_upE:byte
public _ZN10CNetworkPC11IsNetworkUpEv
.text segment byte public use32 'CODE'
_ZN10CNetworkPC11IsNetworkUpEv:
mov al, byte ptr ds:[_ZN10CNetworkPC13sm_network_upE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
