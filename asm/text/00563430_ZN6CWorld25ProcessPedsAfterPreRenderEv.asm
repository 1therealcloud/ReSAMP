.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CPedIntelligence21ProcessAfterPreRenderEv:near
extern _ZN6CTimer21bSkipProcessThisFrameE:byte
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
public _ZN6CWorld25ProcessPedsAfterPreRenderEv
public loc_563444
public loc_56345f
public loc_563463
public loc_563464
.text segment byte public use32 'CODE'
_ZN6CWorld25ProcessPedsAfterPreRenderEv:
mov al, byte ptr ds:[_ZN6CTimer21bSkipProcessThisFrameE]
test al, al
jne short loc_563464
push esi
mov esi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test esi, esi
je short loc_563463
loc_563444:
mov eax, dword ptr [esi]
mov cl, byte ptr [eax + 036h]
mov esi, dword ptr [esi + 4]
and cl, 7
cmp cl, 3
jne short loc_56345f
mov ecx, dword ptr [eax + 047Ch]
call near ptr _ZN16CPedIntelligence21ProcessAfterPreRenderEv
loc_56345f:
test esi, esi
jne short loc_563444
loc_563463:
pop esi
loc_563464:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
