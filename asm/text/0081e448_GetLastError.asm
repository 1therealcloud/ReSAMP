.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_GetLastError:byte
public GetLastError
.text segment byte public use32 'CODE'
GetLastError:
jmp dword ptr ds:[__imp_GetLastError]
.text ends
end
