.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay19m_PedPoolConversionE:byte
public _sub_45C470
.text segment byte public use32 'CODE'
_sub_45C470:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx*4 + _ZN7CReplay19m_PedPoolConversionE]
xor eax, eax
test edx, edx
setge al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
