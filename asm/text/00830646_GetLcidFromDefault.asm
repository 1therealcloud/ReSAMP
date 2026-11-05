.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetUserDefaultLCID@0:byte
extern unk_c9af04:byte
extern unk_c9af08:byte
extern unk_c9af0c:byte
public _GetLcidFromDefault
.text segment byte public use32 'CODE'
_GetLcidFromDefault:
or word ptr ds:[unk_c9af04], 0104h
call dword ptr ds:[__imp__GetUserDefaultLCID@0]
mov dword ptr ds:[unk_c9af0c], eax
mov dword ptr ds:[unk_c9af08], eax
ret
.text ends
end
