.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpCallBack:near
public _RpClumpSetCallBack
public loc_74a250
.text segment byte public use32 'CODE'
_RpClumpSetCallBack:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
test ecx, ecx
je short loc_74a250
mov dword ptr [eax + 028h], ecx
ret
loc_74a250:
mov dword ptr [eax + 028h], offset _ClumpCallBack
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
