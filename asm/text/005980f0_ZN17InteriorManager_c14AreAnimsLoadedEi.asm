.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern aInt_house:byte
extern aInt_office:byte
extern aInt_shop:byte
extern unk_b5d4b0:byte
public _ZN17InteriorManager_c14AreAnimsLoadedEi
public loc_598117
public loc_59813b
public loc_59815f
.text segment byte public use32 'CODE'
_ZN17InteriorManager_c14AreAnimsLoadedEi:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_598117
push offset aInt_house
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
shl eax, 5
mov cl, byte ptr [eax + unk_b5d4b0]
add esp, 4
cmp cl, 1
sete al
ret 4
loc_598117:
cmp eax, 1
jne short loc_59813b
push offset aInt_shop
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
shl eax, 5
mov cl, byte ptr [eax + unk_b5d4b0]
add esp, 4
cmp cl, 1
sete al
ret 4
loc_59813b:
cmp eax, 2
jne short loc_59815f
push offset aInt_office
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
shl eax, 5
mov cl, byte ptr [eax + unk_b5d4b0]
add esp, 4
cmp cl, 1
sete al
ret 4
loc_59815f:
mov eax, dword ptr [esp + 4]
shl eax, 5
cmp byte ptr [eax + unk_b5d4b0], 1
sete al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
