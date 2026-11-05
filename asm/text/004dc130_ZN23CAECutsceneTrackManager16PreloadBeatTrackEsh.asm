.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern beatsStreamIDs:byte
extern sub_4dc0e0:near
public _ZN23CAECutsceneTrackManager16PreloadBeatTrackEsh
.text segment byte public use32 'CODE'
_ZN23CAECutsceneTrackManager16PreloadBeatTrackEsh:
movsx edx, word ptr [esp + 4]
xor eax, eax
mov ax, word ptr [edx*2 + beatsStreamIDs]
mov dword ptr [esp + 4], eax
jmp near ptr sub_4dc0e0
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
