.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_747140
.text segment byte public use32 'CODE'
_sub_747140:
mov eax, dword ptr [esp + 4]
movsx eax, byte ptr [eax + 2]
and eax, 0FFh
ret
db 090h,090h
.text ends
end
