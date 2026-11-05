.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager20GetJoyButtonJustDownEv
public loc_52d1e4
public loc_52d1f3
public loc_52d1fc
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager20GetJoyButtonJustDownEv:
xor eax, eax
mov dl, 080h
loc_52d1e4:
test byte ptr [ecx + eax*1 + 0144h], dl
je short loc_52d1f3
test byte ptr [eax + ecx*1 + 034h], dl
je short loc_52d1fc
loc_52d1f3:
inc eax
cmp eax, 010h
jl short loc_52d1e4
xor eax, eax
ret
loc_52d1fc:
inc eax
ret
db 090h,090h
.text ends
end
