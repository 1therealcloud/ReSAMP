.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern sub_4ce040:near
public _sub_4D3A80
.text segment byte public use32 'CODE'
_sub_4D3A80:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
push eax
mov eax, dword ptr [esp + 8]
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*4]
call near ptr sub_4ce040
ret
db 090h,090h,090h,090h,090h
.text ends
end
