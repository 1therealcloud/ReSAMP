.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAECutsceneTrackManager22GetCutsceneTrackStatusEv
public loc_4dbecf
public loc_4dbed2
public loc_4dbed5
public loc_4dbed8
public loc_4dbedb
public loc_4dbee0
.text segment byte public use32 'CODE'
_ZN23CAECutsceneTrackManager22GetCutsceneTrackStatusEv:
mov eax, dword ptr [ecx + 8]
cmp eax, 7
db 077h,013h ; ja 0x4dbedb
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4dbee0]
dd offset loc_4dbee0
loc_4dbecf:
mov al, 1
ret
loc_4dbed2:
mov al, 2
ret
loc_4dbed5:
mov al, 3
ret
loc_4dbed8:
mov al, 4
ret
loc_4dbedb:
xor al, al
ret
mov edi, edi
loc_4dbee0:
dd offset loc_4dbecf
dd offset loc_4dbecf
dd offset loc_4dbed2
dd offset loc_4dbed5
dd offset loc_4dbed8
dd offset loc_4dbed8
dd offset loc_4dbed8
dd offset loc_4dbed8
.text ends
end
