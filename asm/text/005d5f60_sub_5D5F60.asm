.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern sniperZoomValue:byte
public _sub_5D5F60
.text segment byte public use32 'CODE'
_sub_5D5F60:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[sniperZoomValue]
mov esi, ecx
call near ptr __ftol2
mov byte ptr [esi + 4], al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
