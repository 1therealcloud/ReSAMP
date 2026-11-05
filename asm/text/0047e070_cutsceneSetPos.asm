.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr17ms_cutsceneOffsetE:byte
extern unk_bc4038:byte
extern unk_bc403c:byte
public _cutsceneSetPos
.text segment byte public use32 'CODE'
_cutsceneSetPos:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov dword ptr ds:[_ZN12CCutsceneMgr17ms_cutsceneOffsetE], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_bc4038], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_bc403c], eax
ret
db 090h,090h
.text ends
end
