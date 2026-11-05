.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetLastError@0:byte
public GetLastError
.text segment byte public use32 'CODE'
GetLastError:
jmp dword ptr ds:[__imp__GetLastError@0]
.text ends
end
