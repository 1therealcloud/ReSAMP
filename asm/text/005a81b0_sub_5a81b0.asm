.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN8CClothes26GetPlayerMotionGroupToLoadEv:near
public sub_5a81b0
public loc_5a81d1
public loc_5a81d6
.text segment byte public use32 'CODE'
sub_5a81b0:
call near ptr _ZN8CClothes26GetPlayerMotionGroupToLoadEv
cmp eax, 036h
je short loc_5a81d1
mov edx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea ecx, [eax + eax*4]
mov ecx, dword ptr [edx + ecx*4]
test ecx, ecx
je short loc_5a81d1
mov dl, byte ptr [ecx + 010h]
test dl, dl
jne short loc_5a81d6
loc_5a81d1:
mov eax, 036h
loc_5a81d6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
