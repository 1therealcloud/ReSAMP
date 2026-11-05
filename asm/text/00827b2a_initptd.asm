.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __XcptActTab:byte
public __initptd
.text segment byte public use32 'CODE'
__initptd:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 054h], offset __XcptActTab
mov dword ptr [eax + 014h], 1
ret
.text ends
end
