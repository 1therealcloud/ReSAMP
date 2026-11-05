.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CGrassRenderer13m_windBendingE:byte
public _ZN14CGrassRenderer20SetGlobalWindBendingEf
.text segment byte public use32 'CODE'
_ZN14CGrassRenderer20SetGlobalWindBendingEf:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN14CGrassRenderer13m_windBendingE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
