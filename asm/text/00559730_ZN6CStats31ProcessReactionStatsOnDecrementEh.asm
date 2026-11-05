.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13DecrementStatEtf:near
extern fZero:byte
extern unk_b790b4:byte
public _ZN6CStats31ProcessReactionStatsOnDecrementEh
public loc_559759
.text segment byte public use32 'CODE'
_ZN6CStats31ProcessReactionStatsOnDecrementEh:
cmp byte ptr [esp + 4], 0A5h
jne short loc_559759
fild dword ptr ds:[unk_b790b4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_559759
push 041B80000h
push 015h
call near ptr _ZN6CStats13DecrementStatEtf
add esp, 8
loc_559759:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
