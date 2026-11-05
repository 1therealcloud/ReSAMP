.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK14CDamageManager14GetWheelStatusEi
.text segment byte public use32 'CODE'
_ZNK14CDamageManager14GetWheelStatusEi:
mov eax, dword ptr [esp + 4]
movzx eax, byte ptr [eax + ecx*1 + 5]
ret 4
db 090h,090h,090h,090h
.text ends
end
