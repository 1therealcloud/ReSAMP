.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern unk_858b58:byte
public _ZN8CClothes26GetPlayerMotionGroupToLoadEv
public loc_5a7fef
public loc_5a8010
.text segment byte public use32 'CODE'
_ZN8CClothes26GetPlayerMotionGroupToLoadEv:
push ecx
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[unk_858b58]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_5a7fef
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 4]
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esp + 8]
add esp, 8
fnstsw ax
test ah, 041h
jne short loc_5a7fef
mov eax, 037h
pop ecx
ret
loc_5a7fef:
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[unk_858b58]
add esp, 4
fnstsw ax
test ah, 041h
mov eax, 038h
je short loc_5a8010
mov eax, 036h
loc_5a8010:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
