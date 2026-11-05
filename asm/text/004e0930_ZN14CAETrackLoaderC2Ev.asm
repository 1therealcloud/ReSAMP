.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CAETrackLoaderC2Ev
.text segment byte public use32 'CODE'
_ZN14CAETrackLoaderC2Ev:
mov eax, ecx
mov byte ptr [eax], 0
mov dword ptr [eax + 018h], 0
ret
db 090h,090h,090h
.text ends
end
