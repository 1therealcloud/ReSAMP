.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetKeyboardLayout:byte
public GetKeyboardLayout
.text segment byte public use32 'CODE'
GetKeyboardLayout:
jmp dword ptr ds:[__imp_GetKeyboardLayout]
.text ends
end
