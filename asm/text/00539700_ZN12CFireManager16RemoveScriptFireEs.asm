.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFire10ExtinguishEv:near
public _ZN12CFireManager16RemoveScriptFireEs
public loc_53971a
.text segment byte public use32 'CODE'
_ZN12CFireManager16RemoveScriptFireEs:
movsx eax, word ptr [esp + 4]
lea eax, [eax + eax*4]
lea ecx, [ecx + eax*8]
mov al, byte ptr [ecx]
test al, 2
je short loc_53971a
and al, 0FDh
mov byte ptr [ecx], al
call near ptr _ZN5CFire10ExtinguishEv
loc_53971a:
ret 4
db 090h,090h,090h
.text ends
end
