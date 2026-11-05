.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CFireManager23ClearAllScriptFireFlagsEv
public loc_5397a5
.text segment byte public use32 'CODE'
_ZN12CFireManager23ClearAllScriptFireFlagsEv:
mov eax, 03Ch
loc_5397a5:
and byte ptr [ecx], 0FDh
add ecx, 028h
dec eax
jne short loc_5397a5
ret
db 090h
.text ends
end
