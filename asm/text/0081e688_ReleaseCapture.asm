.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ReleaseCapture@0:byte
public ReleaseCapture
.text segment byte public use32 'CODE'
ReleaseCapture:
jmp dword ptr ds:[__imp__ReleaseCapture@0]
.text ends
end
