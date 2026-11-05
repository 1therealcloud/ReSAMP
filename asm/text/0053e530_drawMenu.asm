.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern _ZN12CMenuManager12DrawFrontEndEv:near
extern unk_ba67a4:byte
public _drawMenu
public loc_53e543
.text segment byte public use32 'CODE'
_drawMenu:
mov al, byte ptr ds:[unk_ba67a4]
test al, al
je short loc_53e543
mov ecx, offset FrontEndMenuManager
jmp near ptr _ZN12CMenuManager12DrawFrontEndEv
loc_53e543:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
