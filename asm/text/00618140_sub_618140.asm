.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c4ExitEv:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
public sub_618140
public loc_618155
.text segment byte public use32 'CODE'
sub_618140:
push ebx
push esi
push edi
mov esi, ecx
call near ptr _ZN16IKChainManager_c4ExitEv
lea ebx, [esi + 0B0Ch]
mov edi, 020h
loc_618155:
push esi
mov ecx, ebx
call near ptr _ZN6List_c7AddItemEP10ListItem_c
add esi, 058h
dec edi
jne short loc_618155
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
