.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g2dEffectPluginOffset:byte
public _sub_4C4A40
.text segment byte public use32 'CODE'
_sub_4C4A40:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[g2dEffectPluginOffset]
mov ecx, dword ptr [edx + ecx*1]
shl eax, 6
lea eax, [ecx + eax*1 + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
