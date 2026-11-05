.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager18GetJoyButtonJustUpEv
public loc_52d1c4
public loc_52d1d3
public loc_52d1dc
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager18GetJoyButtonJustUpEv:
xor eax, eax
mov dl, 080h
loc_52d1c4:
test byte ptr [ecx + eax*1 + 0144h], dl
jne short loc_52d1d3
test byte ptr [eax + ecx*1 + 034h], dl
jne short loc_52d1dc
loc_52d1d3:
inc eax
cmp eax, 010h
jl short loc_52d1c4
xor eax, eax
ret
loc_52d1dc:
inc eax
ret
db 090h,090h
.text ends
end
