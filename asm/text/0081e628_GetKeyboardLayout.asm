.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetKeyboardLayout@4:byte
public GetKeyboardLayout
.text segment byte public use32 'CODE'
GetKeyboardLayout:
jmp dword ptr ds:[__imp__GetKeyboardLayout@4]
.text ends
end
