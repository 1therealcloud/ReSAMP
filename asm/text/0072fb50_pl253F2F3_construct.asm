.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pl253F2F3_Offset:byte
public _pl253F2F3_construct
public loc_72fb65
.text segment byte public use32 'CODE'
_pl253F2F3_construct:
mov ecx, dword ptr ds:[_pl253F2F3_Offset]
test ecx, ecx
mov eax, dword ptr [esp + 4]
jle short loc_72fb65
mov dword ptr [ecx + eax*1], 0
loc_72fb65:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
