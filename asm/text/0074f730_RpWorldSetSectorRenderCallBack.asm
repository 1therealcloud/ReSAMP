.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpSectorDefaultRenderCallBack:near
public _RpWorldSetSectorRenderCallBack
public loc_74f741
.text segment byte public use32 'CODE'
_RpWorldSetSectorRenderCallBack:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
test ecx, ecx
jne short loc_74f741
mov ecx, offset __rpSectorDefaultRenderCallBack
loc_74f741:
mov dword ptr [eax + 068h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
