.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g2dEffectPluginOffset:byte
public _sub_4C4340
public loc_4c4354
.text segment byte public use32 'CODE'
_sub_4C4340:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[g2dEffectPluginOffset]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_4c4354
mov eax, dword ptr [eax]
ret
loc_4c4354:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
