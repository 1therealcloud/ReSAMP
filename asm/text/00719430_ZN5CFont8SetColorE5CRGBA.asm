.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern sniperZoomValue:byte
extern textDrawBoxColor:byte
extern unk_859a3c:byte
extern unk_c71a61:byte
extern unk_c71a62:byte
extern unk_c71a63:byte
extern unk_c71a80:byte
public _ZN5CFont8SetColorE5CRGBA
public loc_719484
.text segment byte public use32 'CODE'
_ZN5CFont8SetColorE5CRGBA:
fld dword ptr ds:[unk_c71a80]
mov eax, dword ptr [esp + 4]
fcomp dword ptr ds:[sniperZoomValue]
mov ecx, eax
mov byte ptr ds:[textDrawBoxColor], al
mov byte ptr ds:[unk_c71a61], ah
shr ecx, 010h
fnstsw ax
mov byte ptr ds:[unk_c71a62], cl
mov byte ptr ds:[unk_c71a63], ch
test ah, 5
jp short loc_719484
movzx eax, ch
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_c71a80]
fmul dword ptr ds:[unk_859a3c]
call near ptr __ftol2
mov byte ptr ds:[unk_c71a63], al
loc_719484:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
