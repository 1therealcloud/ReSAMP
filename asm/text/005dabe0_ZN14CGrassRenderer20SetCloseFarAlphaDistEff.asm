.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CGrassRenderer11m_closeDistE:byte
extern _ZN14CGrassRenderer9m_farDistE:byte
public _ZN14CGrassRenderer20SetCloseFarAlphaDistEff
.text segment byte public use32 'CODE'
_ZN14CGrassRenderer20SetCloseFarAlphaDistEff:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[_ZN14CGrassRenderer11m_closeDistE], eax
mov dword ptr ds:[_ZN14CGrassRenderer9m_farDistE], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
