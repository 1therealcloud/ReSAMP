.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
public _sub_45B0E0
.text segment byte public use32 'CODE'
_sub_45B0E0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
