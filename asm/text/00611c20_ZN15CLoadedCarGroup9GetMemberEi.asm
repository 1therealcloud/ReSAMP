.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CLoadedCarGroup9GetMemberEi
.text segment byte public use32 'CODE'
_ZN15CLoadedCarGroup9GetMemberEi:
mov eax, dword ptr [esp + 4]
movsx eax, word ptr [ecx + eax*2]
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
