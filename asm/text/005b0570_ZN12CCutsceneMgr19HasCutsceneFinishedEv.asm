.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _?CSDatFileLoaded:byte
extern dummy_50AF80:near
extern fOne:byte
public _ZN12CCutsceneMgr19HasCutsceneFinishedEv
public loc_5b0596
public loc_5b0599
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr19HasCutsceneFinishedEv:
mov al, byte ptr ds:[_?CSDatFileLoaded]
test al, al
je short loc_5b0599
mov ecx, offset TheCamera
call near ptr dummy_50AF80
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 044h
jp short loc_5b0596
mov eax, 1
ret
loc_5b0596:
xor eax, eax
ret
loc_5b0599:
mov al, 1
ret
db 090h,090h,090h,090h
.text ends
end
