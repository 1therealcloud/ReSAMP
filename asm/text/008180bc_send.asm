.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__send@16:byte
public send
.text segment byte public use32 'CODE'
send:
jmp dword ptr ds:[__imp__send@16]
.text ends
end
