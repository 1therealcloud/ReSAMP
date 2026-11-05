.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pl253F2F5_TK:byte
public _sub_731700
.text segment byte public use32 'CODE'
_sub_731700:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_pl253F2F5_TK]
mov eax, dword ptr [ecx + eax*1]
ret
db 090h,090h
.text ends
end
