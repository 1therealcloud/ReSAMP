.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
public _sub_5D7BB0
public loc_5d7bc2
.text segment byte public use32 'CODE'
_sub_5D7BB0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
jne short loc_5d7bc2
ret
loc_5d7bc2:
mov eax, dword ptr [eax + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
