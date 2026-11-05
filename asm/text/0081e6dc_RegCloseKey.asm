.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegCloseKey@4:byte
public RegCloseKey
.text segment byte public use32 'CODE'
RegCloseKey:
jmp dword ptr ds:[__imp__RegCloseKey@4]
.text ends
end
