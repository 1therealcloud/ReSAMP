.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g2dEffectPluginOffset:byte
public _pl253F2F8_construct
.text segment byte public use32 'CODE'
_pl253F2F8_construct:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[g2dEffectPluginOffset]
mov dword ptr [ecx + eax*1], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
