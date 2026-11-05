.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _miCjBearBottle:byte
extern _miCjCiggy:byte
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
public _ZN19CPedGroupMembership21GetObjectForPedToHoldEv
public loc_5f6982
public loc_5f6990
.text segment byte public use32 'CODE'
_ZN19CPedGroupMembership21GetObjectForPedToHoldEv:
push ecx
call near ptr _rand
and eax, 0FFFFh
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 021h
jge short loc_5f6982
movzx eax, word ptr ds:[_miCjCiggy]
pop ecx
ret
loc_5f6982:
cmp eax, 042h
jge short loc_5f6990
movzx eax, word ptr ds:[_miCjBearBottle]
pop ecx
ret
loc_5f6990:
or eax, 0FFFFFFFFh
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
