.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17ms_exitEnterStateE:byte
public dummy_43E400
.text segment byte public use32 'CODE'
dummy_43E400:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE]
test eax, eax
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
