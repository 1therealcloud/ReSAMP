.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV14CAEAudioEntity:byte
public _sub_446FF0
.text segment byte public use32 'CODE'
_sub_446FF0:
mov eax, ecx
mov dword ptr [eax], offset _ZTV14CAEAudioEntity
mov dword ptr [eax + 010h], 0
ret
.text ends
end
