.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern sniperZoomValue:byte
extern unk_859a3c:byte
extern unk_c71a63:byte
extern unk_c71a80:byte
extern unk_c71a97:byte
extern unk_c71a98:byte
extern unk_c71a99:byte
extern unk_c71a9a:byte
public _ZN5CFont12SetDropColorE5CRGBA
public loc_719565
.text segment byte public use32 'CODE'
_ZN5CFont12SetDropColorE5CRGBA:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[unk_c71a80]
fcomp dword ptr ds:[sniperZoomValue]
mov byte ptr ds:[unk_c71a97], al
mov byte ptr ds:[unk_c71a98], ah
shr eax, 010h
mov byte ptr ds:[unk_c71a99], al
mov byte ptr ds:[unk_c71a9a], ah
fnstsw ax
test ah, 5
jp short loc_719565
movzx eax, byte ptr ds:[unk_c71a63]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_c71a80]
fmul dword ptr ds:[unk_859a3c]
call near ptr __ftol2
mov byte ptr ds:[unk_c71a9a], al
loc_719565:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
