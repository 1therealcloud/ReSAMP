.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
extern fZero:byte
extern unk_859a3c:byte
public _sub_5D7D60
public loc_5d7d78
.text segment byte public use32 'CODE'
_sub_5D7D60:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
jne short loc_5d7d78
fld dword ptr ds:[fZero]
ret
loc_5d7d78:
movzx edx, byte ptr [eax + 4]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_859a3c]
ret
db 090h,090h,090h,090h,090h
.text ends
end
