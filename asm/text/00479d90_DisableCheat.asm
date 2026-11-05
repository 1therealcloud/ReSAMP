.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCheat15m_aCheatsActiveE:byte
public DisableCheat
.text segment byte public use32 'CODE'
DisableCheat:
mov eax, dword ptr [esp + 4]
mov byte ptr [eax + _ZN6CCheat15m_aCheatsActiveE], 0
ret
db 090h,090h,090h,090h
.text ends
end
