.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CFireManager24IsScriptFireExtinguishedEs
.text segment byte public use32 'CODE'
_ZN12CFireManager24IsScriptFireExtinguishedEs:
movsx eax, word ptr [esp + 4]
lea eax, [eax + eax*4]
mov al, byte ptr [ecx + eax*8]
not al
and al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
