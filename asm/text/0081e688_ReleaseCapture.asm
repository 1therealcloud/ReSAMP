.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ReleaseCapture:byte
public ReleaseCapture
.text segment byte public use32 'CODE'
ReleaseCapture:
jmp dword ptr ds:[__imp_ReleaseCapture]
.text ends
end
