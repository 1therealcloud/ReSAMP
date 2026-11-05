.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV23CAECollisionAudioEntity:byte
public _ZN23CAECollisionAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN23CAECollisionAudioEntityC2Ev:
mov eax, ecx
mov dword ptr [eax + 010h], 0
mov dword ptr [eax], offset _ZTV23CAECollisionAudioEntity
ret
.text ends
end
