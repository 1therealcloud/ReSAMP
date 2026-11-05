.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts26NumberOfScriptSearchLightsE:byte
public _sub_53D5A0
.text segment byte public use32 'CODE'
_sub_53D5A0:
mov ax, word ptr ds:[_ZN11CTheScripts26NumberOfScriptSearchLightsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
