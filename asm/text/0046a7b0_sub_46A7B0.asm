.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel17m_bWaterFogScriptE:byte
public _sub_46A7B0
.text segment byte public use32 'CODE'
_sub_46A7B0:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN11CWaterLevel17m_bWaterFogScriptE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
